using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

[assembly: HookScript(nameof(Scripts.scr_player_enemy_target_validate))]
[assembly: HookScript(nameof(Scripts.scr_isMobAgred))]
[assembly: HookScript(nameof(Scripts.scr_unit_target_is_ally))]
[assembly: HookScript(nameof(Scripts.scr_attack_result_hit))]
[assembly: HookScript(nameof(Scripts.scr_attack_result_block))]
[assembly: HookScript(nameof(Scripts.scr_skill_damage))]

namespace StoneshardMP.Features.Combat;

// Friendly fire and teammate targeting (#79): a player can aim at another player's stand-in, and what they do to it -
// a weapon's swing, a shot and its area, a spell, a skill, a summon's hit, a throw - hurts that player. The stand-in
// carries the player's real defensive stats (their profile: resistances, dodge, protection, block - PlayerManager), so an
// attack on it resolves in our game as the game resolves any attack, with their real armour, dodge and block counted; the
// damage it did - already after all of that - goes to their game (PlayerHitPacket), which takes it off their real
// character (Combat.Hit, the game's plain damage: the attack's damage is already after armour and resistances). Left with
// none, the game's death runs for them as any death does (DeathSync).
//
// - Weapon attacks (a melee blow, a shot, an area blow): Combat.OnAttack, which runs once an attack has resolved - its
//   damage already dealt to the stand-in - and says who attacked whom and how much it did. Ours on another player's
//   stand-in is sent to that player.
// - Spells, skills, summons and throws (scr_simple_damage, where every such hit ends): our own doing on another player's
//   stand-in is sent the same way, as CombatSync sends such damage to the owner's units. Only ours: a bleed or poison
//   ticking, fire underfoot - not our doing - is the player's own game's concern, not sent.
// - A block on a stand-in, whoever dealt the blow - the place's units' arrows and stones (as CombatSync sends their
//   hits), another player's shot or swing, and a magic projectile's shell, which rolls the block itself through
//   scr_skill_damage and never an attack's block result: the stand-in's block recovery was spent here, so how much
//   it spent goes to their player (PlayerBlockPacket) and their real character spends the same. Without it the
//   damage of a blocked shot arrived (or, the block taking it all, nothing did) with their Block_Power untouched -
//   and a blocked fireball left it wholly untouched, its spending never leaving the game the shell flew in.
// - Targeting: the stand-in's is_player_enemy is set (Player.cs, PlayerManager.Step), so the game's click-to-attack
//   picks it as a target rather than ignoring it.
public sealed class FriendlyFire
{
    private readonly ModContext _context;
    private readonly Session _session;
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;
    // (A spell's, skill's, summon's or throw's damage being dealt to a stand-in: its health before, so the damage is the
    // difference after.)
    private readonly Stack<(Instance Target, int Slot, double Health)?> _damages = new();
    // (A block on a stand-in under way, its recovery before: nested blocks (a counterattack's) stack like attacks do.)
    private sealed class BlockFrame
    {
        public required int Slot { get; init; }
        public required Instance Target { get; init; }
        public float RecoveryBefore { get; set; }
    }

    private readonly Stack<BlockFrame?> _blocks = new();
    // (A weapon attack's hit (scr_attack_result_hit) applies its damage through scr_simple_damage too; while one is
    // running, scr_simple_damage's forwarding is skipped - Combat.OnAttack sends that hit. Spells, which don't run an
    // attack hit, still forward here.)
    private int _attacking;

    public FriendlyFire(ModContext context, Session session, PlayerManager players, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _players = players;
        _inSharedWorld = inSharedWorld;
        StoneForge.Combat.OnAttack(context, ForwardAttack);
        Scripts.scr_simple_damage.Before(context, call =>
        {
            _damages.Push(DamageStarted(call));
            return false;
        });
        Scripts.scr_simple_damage.After(context, call =>
        {
            if (_damages.Count == 0 || _damages.Pop() is not { } damage)
                return;
            if (damage.Target.Exists)
            {
                double dealt = damage.Health - damage.Target.Get("HP").AsReal;
                if (dealt > 0)
                    Send(damage.Slot, dealt, "a spell");
            }
        });
        // A weapon attack's hit (melee, a shot, a throw) runs scr_attack_result_hit, which applies its damage through
        // scr_simple_damage; while it runs, skip that forwarding - Combat.OnAttack sends the hit. Spells don't run an
        // attack hit, so they still forward above.
        Scripts.scr_attack_result_hit.Before(context, _ =>
        {
            _attacking++;
            return false;
        });
        Scripts.scr_attack_result_hit.After(context, _ => _attacking--);
        // A stand-in blocked here (scr_attack_result_block's first argument is the target - its Self is the attacker,
        // as Combat.OnAttack reads it): its Block_RecoveryStatus was spent here, whatever dealt the blow - one of the
        // place's units' arrow, sling stone or throw, or another player's shot or swing. The damage goes to their game
        // as a hit (CombatSync's StandInHitPacket, ForwardAttack's PlayerHitPacket) - or nowhere, when the block took
        // it all - but the block power spent stayed here, on the stand-in, whose next step puts their profile's
        // Block_Power back: send how much recovery the block spent, so their real character spends the same.
        Scripts.scr_attack_result_block.Before(context, call =>
        {
            _blocks.Push(BlockStarted(call));
            return false;
        });
        Scripts.scr_attack_result_block.After(context, call =>
        {
            if (_blocks.Count > 0 && _blocks.Pop() is { } block)
                BlockFinished(block);
        });
        // A magic projectile's block (a fireball, a bolt of lightning - a missile shell's own landing, o_shell_damage):
        // the shell rolls its target's block itself (scr_attack_shot_block_chance) and scr_skill_damage carries the
        // target's Block_Power into scr_damage_calculation, which spends the target's Block_RecoveryStatus at its end.
        // No scr_attack_result_block runs for a shell, so the hooks above never see it, and the spending stayed on the
        // stand-in - lost at its next step, their profile's Block_Power put back over it - while their real character's
        // block power went untouched. Measured the same way around scr_skill_damage (its first argument is the target
        // too) and sent the same (PlayerBlockPacket). (The spending is scr_damage_calculation's own, at its end: each
        // damage type's reduction is min(its damage, k * Block_Power * its share of the whole), k = 1 for the four
        // physical types and 0.66 for the nine magic ones, and what comes off the recovery is
        // round(physical reductions + magic reductions * 2) - the magic side's total doubled, so a magic shell's block
        // spends twice the recovery its own reductions show, where a physical one spends what they show. It is
        // measured, not worked out here: the stand-in's Block_Power is the player's synced one, so the game's own
        // figure for it is the player's to spend - and ReceiveBlock spends it the game's way, the recovery down by it
        // and Block_Power from it.)
        Scripts.scr_skill_damage.Before(context, call =>
        {
            _blocks.Push(BlockStarted(call));
            return false;
        });
        Scripts.scr_skill_damage.After(context, call =>
        {
            if (_blocks.Count > 0 && _blocks.Pop() is { } block)
                BlockFinished(block);
        });
        session.On<PlayerHitPacket>(ReceiveHit);
        session.On<PlayerBlockPacket>(ReceiveBlock);
        // A player's stand-in (or summon) is never "aggroed": scr_isMobAgred says false for it, so the game's
        // auto-targeting (scr_player_enemy_target_validate's nearest-enemy pick, Distracting Shot) leaves it alone -
        // without an is_o_NPC_ancestor flag, which makes the damage scripts read NPC fields the stand-in doesn't have
        // and crash.
        Scripts.scr_isMobAgred.Before(context, call =>
        {
            if (!_inSharedWorld() || call.Args.Length < 1 || call.Args[0].Kind != GmKind.Real)
                return false;
            Instance unit = Instance.Of(call.Args[0]);
            if (unit.Exists && (!unit.Get("mp_slot").IsUndefined || !unit.Get("mp_summon").IsUndefined))
            {
                _context.Log($"Friendly fire: agred {Gm.ObjectGetName(unit.Get("object_index").AsInt)} -> false");
                call.Result = false;
                return true;
            }
            return false;
        });
        // The player aiming at a stand-in (or summon) sees it as their ally, so scr_unit_target_is_enemy (its negation)
        // says false and the game's nearest-enemy auto-targeting leaves it alone - while an enemy's view of it is
        // untouched (the enemy AI still goes for it).
        Scripts.scr_unit_target_is_ally.Before(context, call =>
        {
            if (!_inSharedWorld() || call.Args.Length < 2 || call.Args[0].Kind != GmKind.Real || call.Args[1].Kind != GmKind.Real)
                return false;
            Instance a = Instance.Of(call.Args[0]);
            Instance b = Instance.Of(call.Args[1]);
            if (!a.Exists || !b.Exists)
                return false;
            bool aPlayer = Handles.IsPlayerObject(a.Get("object_index").AsInt);
            bool bPlayer = Handles.IsPlayerObject(b.Get("object_index").AsInt);
            bool aMp = !a.Get("mp_slot").IsUndefined || !a.Get("mp_summon").IsUndefined;
            bool bMp = !b.Get("mp_slot").IsUndefined || !b.Get("mp_summon").IsUndefined;
            if ((aPlayer && bMp) || (bPlayer && aMp))
            {
                _context.Log($"Friendly fire: ally {Gm.ObjectGetName(a.Get("object_index").AsInt)} vs {Gm.ObjectGetName(b.Get("object_index").AsInt)} -> true");
                call.Result = true;
                return true;
            }
            return false;
        });
        // A player's stand-in (or summon) is a "fake body", not a real enemy: skip the game's click-to-attack
        // validate/retarget (scr_player_enemy_target_validate) for it, so it's attacked directly. The NPC-ish retarget
        // logic reads fields a stand-in doesn't carry (is_o_NPC_ancestor makes scr_isMobAgred say "not aggroed", and the
        // retarget then leaves an undefined target) - skipping it keeps scr_attack from reading that undefined value.
        Scripts.scr_player_enemy_target_validate.Before(context, call =>
        {
            if (!_inSharedWorld() || !Gm.InGame || call.Args.Length < 1 || call.Args[0].Kind != GmKind.Real)
                return false;
            Instance target = Instance.Of(call.Args[0]);
            if (target.IsNone || !target.Exists)
                return false;
            if (target.Get("mp_slot").IsUndefined && target.Get("mp_summon").IsUndefined)
                return false;
            _context.Log($"Friendly fire: blocking target validation for {Gm.ObjectGetName(target.Get("object_index").AsInt)}");
            call.Result = call.Args[0];
            return true;
        });
        // Distracting Shot's "nearest enemy" pick (o_distracting_shot_Alarm_0) treats any non-Unbreakable, non-NPC unit
        // as an enemy, so it grabs a teammate's stand-in. Mark stand-ins as NPCs just for that pick, then unmark them -
        // the damage scripts never read a stand-in's fields here, because the pick skips it.
        context.OnCode("gml_Object_o_distracting_shot_Alarm_0",
            before: (_, _) =>
            {
                MarkStandInsNpc(true);
                return false;
            },
            after: (_, _) => MarkStandInsNpc(false));
    }

    // A stand-in marked (or unmarked) as an NPC, just for a skill's nearest-enemy pick.
    private void MarkStandInsNpc(bool on)
    {
        foreach (var player in _session.Players)
        {
            Instance unit = _players.UnitOf(player.Slot);
            if (!unit.IsNone && unit.Exists && unit.Get("object_index").AsInt == _players.ObjectIndex)
                unit["is_o_NPC_ancestor"] = on;
        }
    }

    // A weapon attack resolved (Combat.OnAttack): ours on another player's stand-in - sent to them. (Logged even when it
    // did none, to see an attack reaching the outcome against a stand-in.)
    private void ForwardAttack(Attack attack)
    {
        if (!_inSharedWorld() || !Gm.InGame)
            return;
        Instance attacker = attack.Attacker.Instance;
        if (!CombatSync.IsOursDeep(attacker))
            return;
        int? slot = StandInSlot(attack.Target.Instance);
        if (slot is { } s)
            _context.Log($"Friendly fire: our attack on {NameOf(s)} did {attack.Damage} (hit {attack.IsHit})");
        if (slot is not { } hit || attack.Damage <= 0)
            return;
        Send(hit, attack.Damage, "a hit");
    }

    // A spell's, skill's, summon's or throw's damage starting (scr_simple_damage(target, amount)) to another player's
    // stand-in: its health before, so what it took is the difference once it's done. Ours only (its source our player,
    // our summon, or anything of theirs). (Logged when ours on a stand-in, to see the amount and health.)
    private (Instance Target, int Slot, double Health)? DamageStarted(ScriptCall call)
    {
        if (!_inSharedWorld() || !Gm.InGame || call.Args.Length < 2 || _attacking > 0)
            return null;
        bool ours = CombatSync.IsOursDeep(call.Self);
        int? slot = StandInSlot(Instance.Of(call.Args[0]));
        if (ours && slot is { } s)
            _context.Log($"Friendly fire: our spell on {NameOf(s)} for {call.Args[1]} (HP {Instance.Of(call.Args[0]).Get("HP").AsReal})");
        if (!ours || slot is not { } hit)
            return null;
        Instance target = Handles.Kept(Instance.Of(call.Args[0]));
        return (target, hit, target.Get("HP").AsReal);
    }

    // A block on a player's stand-in starting: whose it is, and its Block_RecoveryStatus before the block spends it.
    // (A summon's stand-in: none - its stats aren't its caster's profile, as its hits aren't worked out against them.)
    private BlockFrame? BlockStarted(ScriptCall call)
    {
        if (!_inSharedWorld() || !Gm.InGame || call.Args.Length < 1)
            return null;
        Instance target = Instance.Of(call.Args[0]);
        if (StandInSlot(target) is not { } slot)
            return null;
        return new BlockFrame
        {
            Slot = slot,
            Target = target.Persist(),
            RecoveryBefore = (float)target.Get("Block_RecoveryStatus").AsReal,
        };
    }

    // The block done: what it took off the stand-in's recovery goes to its player, to spend there too. (A block inside
    // this one already sent what it spent: taken out of this one's, so the same recovery isn't sent - and spent - twice.)
    private void BlockFinished(BlockFrame block)
    {
        Instance target = block.Target;
        if (!target.Exists)
            return;
        float spent = block.RecoveryBefore - (float)target.Get("Block_RecoveryStatus").AsReal;
        if (spent <= 0)
            return;
        if (_blocks.Count > 0 && _blocks.Peek() is { } parent && parent.Target.Equals(target))
            parent.RecoveryBefore -= spent;
        _session.Send(new PlayerBlockPacket(spent), block.Slot);
        _context.Log($"{NameOf(block.Slot)} blocked here, block recovery spent {spent:0.00}");
    }

    // A player's stand-in (not a summon's): the player object, marked mp_slot and not mp_summon. None otherwise.
    private int? StandInSlot(Instance unit)
    {
        if (unit.IsNone || !unit.Exists || unit.Get("object_index").AsInt != _players.ObjectIndex)
            return null;
        GmValue slot = unit.Get("mp_slot");
        if (slot.IsUndefined || !unit.Get("mp_summon").IsUndefined)
            return null;
        return slot.AsInt;
    }

    private void Send(int slot, double damage, string what)
    {
        _session.Send(new PlayerHitPacket((float)damage), slot);
        string name = NameOf(slot);
        _context.Log($"Friendly fire: {what} dealt {damage} to {name}");
    }

    // Another player's hit, dealt to our real character as the game deals plain damage (scr_simple_damage). Left with
    // none, the game's death runs for us as any death does.
    private void ReceiveHit(RemotePlayer from, PlayerHitPacket hit)
    {
        if (!_inSharedWorld() || !Gm.InGame)
            return;
        Instance player = OurPlayer.Instance;
        if (player.IsNone || hit.Damage <= 0)
            return;
        Instance attacker = _players.UnitOf(from.Slot);
        StoneForge.Combat.Hit(player, hit.Damage, attacker.IsNone ? null : attacker);
        _context.Log($"{from.Name} hit us for {hit.Damage} (friendly fire)");
    }

    // Our stand-in blocked in another game (an arrow, a sling stone, a throw, a swing or a magic shell there): that
    // game sends how much block recovery the block spent - spend the same here, as the game spends it in
    // scr_damage_calculation (the recovery down by that much, Block_Power from it: setting Block_Power alone would be
    // put back from the recovery at the next turn).
    private void ReceiveBlock(RemotePlayer from, PlayerBlockPacket block)
    {
        if (!_inSharedWorld() || !Gm.InGame || block.BlockSpent <= 0)
            return;
        Instance player = OurPlayer.Instance;
        if (player.IsNone || !player.Exists)
            return;
        double max = player.Get("Block_PowerMax").AsReal;
        double recovery = player.Get("Block_RecoveryStatus") is { IsUndefined: false } current
            ? current.AsReal
            : max > 0 ? player.Get("Block_Power").AsReal / max : 0;
        recovery = Math.Clamp(recovery - block.BlockSpent, 0, 1);
        player["Block_RecoveryStatus"] = recovery;
        if (max > 0)
            player["Block_Power"] = Math.Round(max * recovery);
        _context.Log($"{from.Name} made us block, block recovery spent {block.BlockSpent:0.00} (Block_Power {player.Get("Block_Power").AsReal})");
    }

    private string NameOf(int slot) => _session.Players.FirstOrDefault(p => p.Slot == slot)?.Name ?? $"player {slot}";
}
