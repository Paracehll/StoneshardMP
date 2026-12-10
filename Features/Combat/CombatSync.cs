using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Clock;
using StoneshardMP.Features.Log;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Sounds;
using StoneshardMP.Features.Summons;
using StoneshardMP.Net;

// The game's attack: hooked to see what a follower's attacks do to the owner's units, and to send the owner's units'
// attacks on followers to their games.
[assembly: HookScript(nameof(Scripts.scr_attack))]
// A unit put on another cell (a knockback, a pull), and effects put on it: a follower's own, on its copies of the owner's
// units, go to the owner.
[assembly: HookScript(nameof(Scripts.scr_change_coordinat))]
[assembly: HookScript(nameof(Scripts.scr_effect_create))]
[assembly: HookScript(nameof(Scripts.scr_effect_update))]
// (A knockback - o_knockback's, from an attack or a skill: ours when its owner is our player.)
[assembly: HookScript(nameof(Scripts.scr_knockback))]
// Damage dealt any way but an attack - a skill's or spell's (scr_skill_damage, scr_damage_with_calc), a summon's, a
// throw's - all comes off a unit's health here: a follower's own, to one of the owner's units, goes to the owner.
[assembly: HookScript(nameof(Scripts.scr_simple_damage))]
// The damage a blow works out against its target - scr_skill_damage and scr_damage_with_calc read it, and so do the
// attack's outcomes (scr_attack_result_hit and its kin): with teamkill off, a player's own doing on another player's
// stand-in is refused here, before anything is worked out and while there's nothing yet to show for it.
[assembly: HookScript(nameof(Scripts.scr_damage_calculation))]
// A stand-in of another player's blocked a blow of ours (the only kind that resolves against a stand-in here): its
// Block_Power was spent in the roll - their game spends their real character's the same way.
[assembly: HookScript(nameof(Scripts.scr_attack_result_block))]

namespace StoneshardMP.Features.Combat;

// Combat where players are together. Each game resolves the fights its own character is in - it has the real stats,
// gear, buffs and skills - and the units of the place's owner (AreaOwnership: whoever got there first) are the real ones
// (AreaUnits):
// - A follower's attacks: the follower rolls them against its copy of the owner's unit, as the game does (scr_attack: hit,
//   dodge, block, crit, its own weapon); what they did - the damage, and whether it left the unit with none - goes to
//   the owner, which deals it to the real unit as from that follower's stand-in. Whether it dies is the owner's to say: the
//   follower's copy is kept alive, and goes when the owner's roster says so (its corpse and loot come with the owner's).
//   Every attack on one of the owner's units in a follower's game is the follower's own: there, their AI is off.
// - What else a follower's own actions do to the owner's units goes to the owner too, from the game's own scripts for it:
//   a unit put on another cell (scr_change_coordinat) inside our player's attack or a knockback our player owns is
//   moved there on the owner (UnitMovedPacket); an effect put on one (scr_effect_create - a stun, a bleed - or refreshed:
//   scr_effect_update) inside our attack or knockback, or one our player owns (a skill's), is put on the real one, from
//   the follower's stand-in (UnitEffectPacket). Otherwise the owner's unit stays where it was and acts unstunned, and the
//   two games' units drift apart. Only ours: the game moves units and refreshes their own buffs (No Retreat...) for
//   reasons of its own, which are the owner's to have. The owner's roster then carries both back (AreaUnits: its cells,
//   and the effects on its units).
// - The owner's units' attacks on a follower: its enemies go for the follower's stand-in as for the player (it's in the
//   "Player" faction list). Their attack on it isn't resolved on the owner: the follower's game has its copy of the unit
//   attack the follower's character, with the character's real armour, dodge and block.
// - What the owner's units do to a follower without an attack - a magic shell, an arrow, a thrown item, a skill - never
//   calls scr_attack: it lands on the follower's stand-in as plain damage (scr_simple_damage), and the stand-in has none
//   of their health or gear. It goes to their game as a hit on their real character (or summon), which takes it there.
//   The stand-in reads as breakable and sits on its cell as an ordinary enemy (the game's checks skip anything else),
//   so those hits get there at all. Its click events run as any target's now (FriendlyFire): what our player does to
//   it goes to its player's game as below.
// - The floating damage and healing text (scr_damage_info) is shared too: it's only the game's own text at the entity
//   it belongs to, never damage or another action. A text made by a hit we just applied in another game stays there, so
//   one hit shows one number, not the sender's and the receiver's.
// - Kills: XP is shared. When a unit any player took part in dies on the owner, every player in that place within 20
//   tiles gets its XP - a follower's game works it out from its copy of the unit as the game does (o_enemy's Destroy), and
//   the owner's comes from the game's own death code.
// - A unit its own passive holds up - the blood golem's exploding countdown, a doom thrall's, a chainbound's unbreakable,
//   a KO'd NPC: a killing blow dealt it from here is still sent as one, dealt in full on the owner so the real unit's own
//   passive takes over (its dying throw, then its death - brought below one health, the game holds it there itself). The
//   copy it held stands at one health till the roster says otherwise, and what the copy's dying throw deals to us here is
//   undone: the real one's game deals the same and sends it as a hit on us.
// - Skills' and spells' damage: whatever a follower's own doing takes off one of the owner's units by the game's damage
//   (scr_simple_damage - where every skill, spell, summon and thrown hit ends; an attack's own hit is counted above) - its
//   source our player, our summon, or anything of theirs (the spell, the skill, the projectile: its owner) - goes to the
//   owner as a hit, as an attack's does. The effects such things put on it go too: theirs, not only an attack's.
// - Players harming players (FriendlyFire, PR #99's way): a player's stand-in is a target like any enemy - it carries
//   is_player_enemy (Player.cs sets it true, against the PR's false: this fork's cursor reads it), so the game's own
//   click-to-attack picks it up, with the target validate skipped for it (AutoTargetGuard), and what another player
//   does to it - a weapon's swing, a shot and its area, a spell, a skill, a summon's hit, a throw - resolves against
//   it in the attacker's game (it wears the player's real defensive stats - their profile: resistances, dodge,
//   protection, block, crit avoidance, and whether they can block), and the damage it did - already after all of
//   that - goes to their game as a hit whose attacker is -1 (a player, no roster id to name), which takes it off
//   their real character as the game's plain damage. A stand-in that blocked spends its Block_Power the same way
//   (PlayerBlockPacket). Left with none, the game's death runs for them as any death does (DeathSync). The "Allow
//   teamkill" setting still rules it: a player's own doing goes only when the hand's setting is on (the sends), and
//   is refused by a receiver whose setting is off (ReceivePlayerHit, ReceiveBlock) - off, the damage a player's own
//   doing works out on a stand-in is none (scr_damage_calculation), so no number shows and nothing comes off it.
//   Status effects a player's spell puts on a stand-in stay in the caster's game: not sent, as the PR has it.
// - Movement spells (Wormhole, Planar Exchange) take another player along whatever the setting is: wherever the spell
//   put their stand-in - any move of it inside the spell's own alarms - they're told, and their game puts their real
//   character there (their state carries it on).
// (Still to come: players knocked out.)
public sealed class CombatSync
{
    // (How near a kill a player gets its share of the XP, in tiles - the game's own reach for its player.)
    private const int KillXpReach = 20;

    // An attack on a stand-in, waiting for the call to finish so it can be sent to its player.
    private sealed class PendingAttack
    {
        public required int Slot { get; init; }
        public required long SummonId { get; init; }
        public required long UnitId { get; init; }
    }

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaUnits _areaUnits;
    private readonly AreaOwnership _ownership;
    private readonly PlayerManager _players;
    private readonly FrameLogSync _frameLog;
    private readonly SoundSync _sounds;
    private readonly Func<bool> _inSharedWorld;
    // Whether an attack or a spell that reaches another player may harm them (the teamkill rule's top level).
    // Off, our harm on a stand-in is refused before it's even worked out: no damage calculated, no number, and
    // no plain damage taken - only the movement spells still take them, and a status or damage another player
    // sends is refused on arrival. On, both go to their game as packets.
    private readonly Func<bool> _allowTeamkill;
    // Follower: attacks under way (one may start inside another: a counterattack), each on one of the owner's units with
    // its health before - or null, an attack on anything else.
    private readonly Stack<(Instance Target, long HostId, double Health)?> _attacks = new();
    // Owner: which players (slots) have hit each of our units (by sync id) - when it dies, a player took part.
    private readonly Dictionary<long, HashSet<int>> _hitBy = new();
    // Follower: inside the owner's unit's attack on us (ReceiveAttack) - what it does to itself is the owner's; and inside a
    // refresh of an effect (scr_effect_update), which makes one when it must - sent as the refresh, not again as made.
    private int _hostsAttack, _refreshing;
    // Follower: our player's own action under way - its attack, or a knockback it owns (each pushed as whether it's ours:
    // they nest) - while what it does to the owner's units is ours to send.
    private readonly Stack<bool> _actions = new();
    // Follower: damage being dealt (scr_simple_damage) to one of the owner's units - each with its health before, and
    // whether it's ours (sent to the owner) or not (undone here: the owner's own copy takes it) - or null, any other.
    private readonly Stack<(Instance Target, long HostId, double Health, bool Ours)?> _damages = new();
    // Follower: every blow (scr_simple_damage) landing on one of the owner's units, each with its health before - an
    // attack's own hit included, whose account the attack's Finished keeps - or null, any other.
    private readonly Stack<(Instance Target, long HostId, double Health)?> _blows = new();
    // Follower: blows that had killed one of the owner's units but the unit's own cheat-death passive held up at one
    // health (the blood golem's exploding countdown, a doom thrall's, a chainbound's unbreakable, a KO'd NPC's - the
    // game clamps the health back inside the damage). Killing blows still: sent as one, so the owner's real unit is
    // brought below one health and its own passive takes over there - else it is left standing at one for good, while
    // our copy dies of its dying throw and the roster makes the unit anew, whole again.
    private readonly List<(Instance Target, long HostId)> _absorbed = new();
    // Follower: damage a copy of the owner's is dealing to our own character or summon, outside the owner's unit's
    // attack replay - the real unit's game deals the same damage and sends it as a hit on us, so a copy's own is that
    // blow twice: each with its health before, or null, any other.
    private readonly Stack<(Instance Target, double Health)?> _theirHits = new();
    // Owner: plain damage dealt to a player's or summon's stand-in here - its health before, whose stand-in, and the sync
    // id of one of our units it came from. Nested hits are possible (a hit's own effects), so this is a stack like theirs.
    private readonly Stack<(Instance Target, double Health, int Slot, long SummonId, long UnitId)?> _standInHits = new();
    private int _ourActions;
    // Follower: inside our Planar Exchange's swap (o_planar_exchange's alarm 0) - what it moves traded places.
    private int _swapping;
    // Inside a spell whose moves and effects reach the owner from its own alarms (Planar Exchange, Wormhole): what it does
    // to the owner's units, and why it isn't sent if it isn't, goes in the log - neither reached the host in a report
    // (#29), with nothing logged on either side.
    private int _tracing;
    // Owner: units a follower's swap (Planar Exchange) just moved - their player's stand-in, told its old cell again (a
    // stale state sent before the swap) before the swap's own state came, would move back onto it, and MakeWay pushes the
    // swapped unit aside. Not for a moment, while the follower's fresh state has their stand-in where the swap put it.
    private readonly Dictionary<Instance, long> _justSwapped = new();
    private const long SwappedKeepMs = 1500;
    // Showing a health-change text we received (not one to send back).
    private bool _showingHealthChange;
    // Owner: the attack on a player's stand-in that a hook has just begun, paired with _attacks above (null otherwise).
    private readonly Stack<PendingAttack?> _pendingAttacks = new();

    public CombatSync(ModContext context, Session session, AreaUnits areaUnits, AreaOwnership ownership, PlayerManager players,
        FrameLogSync frameLog, SoundSync sounds, Func<bool> inSharedWorld, Func<bool> allowTeamkill)
    {
        _context = context;
        _session = session;
        _areaUnits = areaUnits;
        _ownership = ownership;
        _players = players;
        _frameLog = frameLog;
        _sounds = sounds;
        _inSharedWorld = inSharedWorld;
        _allowTeamkill = allowTeamkill;
        Scripts.scr_attack.Before(context, call =>
        {
            if (AttackOnPlayer(call, out PendingAttack? pending))
            {
                _attacks.Push(null);
                _pendingAttacks.Push(pending);
                Begin(false);
                return true;
            }
            _attacks.Push(Started(call));
            _pendingAttacks.Push(null);
            Begin(IsOurPlayer(call.Self));
            return false;
        });
        Scripts.scr_attack.After(context, _ =>
        {
            PendingAttack? pending = _pendingAttacks.Count > 0 ? _pendingAttacks.Pop() : null;
            End();
            if (_attacks.Count > 0 && _attacks.Pop() is { } attack)
                Finished(attack);
            if (pending is not null)
                SendAttack(pending);
        });
        // (A stand-in of another player's blocked a blow resolved here - our own hand's, the only kind that runs
        // against a stand-in: its Block_Power was spent in the roll, and their game spends their real character's
        // the same way. Only while the setting permits the harm at all: a block is part of landing it. A summon's
        // stand-in is its caster's game's to run - its block power is theirs to spend.)
        Scripts.scr_attack_result_block.After(context, call =>
        {
            if (!Gm.InGame || !_inSharedWorld() || !_allowTeamkill()
                || StandInSlotOf(call.Self) is not { } slot
                || !Instance.Of(call.Self).Get("mp_summon").IsUndefined)
                return;
            float power = (float)call.Self.Get("Block_Power").AsReal;
            _session.Send(new PlayerBlockPacket(power), slot);
            _context.Log($"Friendly fire: {_session.Players.First(p => p.Slot == slot).Name} blocked, Block_Power {power}");
        });
        // (A knockback our player owns: what it does is ours.)
        Scripts.scr_knockback.Before(context, call =>
        {
            Begin(call.Self.Exists && IsOurPlayer(Handles.Owner(call.Self.Get("owner"))));
            return false;
        });
        Scripts.scr_knockback.After(context, _ => End());
        // (A thrown net landing - ours: the net it puts on its target is ours. The game makes the net the target's own
        // effect, so it's known by this.)
        context.OnCode("gml_Object_o_net_throw_Alarm_0",
            before: (net, _) =>
            {
                Begin(!net.IsNone && IsOursDeep(net));
                return false;
            },
            after: (_, _) => End());
        // (Planar Exchange's swap, when its two are put in each other's place - ours when its owner is our player: it runs
        // from the spell's own alarm, not our player's action.)
        context.OnCode("gml_Object_o_planar_exchange_Alarm_0",
            before: (exchange, _) =>
            {
                bool ours = !exchange.IsNone && IsOursDeep(exchange);
                Trace("Planar Exchange", exchange, ours);
                Begin(ours);
                _swapping++;
                _tracing++;
                return false;
            },
            after: (exchange, _) =>
            {
                _swapping = Math.Max(0, _swapping - 1);
                _tracing = Math.Max(0, _tracing - 1);
                End();
            });
        // (Wormhole's mark taking its target back, from the mark's own alarms - ours when its owner is our player: what it
        // moves is ours, to the owner.)
        foreach (string alarm in new[] { "gml_Object_o_wormhole_mark_Alarm_2", "gml_Object_o_wormhole_mark_Alarm_3" })
            context.OnCode(alarm,
                before: (mark, _) =>
                {
                    bool ours = !mark.IsNone && IsOursDeep(mark);
                    Trace("Wormhole's mark", mark, ours);
                    Begin(ours);
                    _tracing++;
                    return false;
                },
                after: (mark, _) =>
                {
                    _tracing = Math.Max(0, _tracing - 1);
                    End();
                });
        // (Wormhole's cast reaching its target - its debuff, o_db_wormhole, put on it: traced.)
        context.OnCode("gml_Object_o_wormhole_birth_Other_10",
            before: (birth, _) =>
            {
                Trace("Wormhole", birth, !birth.IsNone && IsOursDeep(birth));
                _tracing++;
                return false;
            },
            after: (_, _) => _tracing = Math.Max(0, _tracing - 1));
        // (A unit's death: o_enemy's Destroy, its children's too - they inherit it.)
        context.OnCode("gml_Object_o_enemy_Destroy_0", before: (self, _) =>
        {
            Destroyed(self);
            return false;
        });
        // (A follower's own actions on the owner's units: where they put them, and the effects they put on them.)
        Scripts.scr_change_coordinat.After(context, CoordinatesChanged);
        Scripts.scr_effect_create.After(context, EffectCreated);
        Scripts.scr_effect_update.Before(context, _ =>
        {
            _refreshing++;
            return false;
        });
        // Teamkill off: our own doing on another player's stand-in (their character's, or a summon's) is no harm at
        // all. The damage is never worked out - the calculation refused, so the callers deal what it returned: none,
        // and with none dealt they take no health off, show no number, no blood, no hit sound, and FriendlyFire has
        // nothing to send. PvE - one of the place's units' doing - is not ours, and is worked out as ever, its figure
        // the one the player's own game takes.
        Scripts.scr_damage_calculation.Before(context, call =>
        {
            if (!Gm.InGame || !_inSharedWorld() || _allowTeamkill() || call.Args.Length < 1
                || StandInSlotOf(call.Args[0]) is not { } slot || !IsOursDeep(call.Self))
                return false;
            call.Result = 0;
            _context.Log($"Teamkill off: no damage worked out on {_session.Players.First(p => p.Slot == slot).Name}");
            return true;
        });
        // (A skill's, spell's, summon's or throw's damage to one of the owner's units: ours, to the owner. Refused
        // whole when it's our own doing on a stand-in with teamkill off - StandInHitRefused - nothing pushed, and
        // the call itself skipped: the stacks stay balanced for the After, which runs either way.)
        Scripts.scr_simple_damage.Before(context, call =>
        {
            bool refused = StandInHitRefused(call);
            _blows.Push(refused ? null : BlowStarted(call));
            _theirHits.Push(refused ? null : OnUsStarted(call));
            _damages.Push(refused ? null : DamageStarted(call));
            _standInHits.Push(refused ? null : StandInHitStarted(call));
            return refused;
        });
        Scripts.scr_simple_damage.After(context, call =>
        {
            if (_standInHits.Count > 0 && _standInHits.Pop() is { } standIn)
                SentToPlayer(standIn);
            if (_theirHits.Count > 0 && _theirHits.Pop() is { } onUs)
                OnUsUndone(onUs);
            if (_blows.Count > 0 && _blows.Pop() is { } blow)
                BlowFinished(blow, call.Result);
            if (_damages.Count == 0 || _damages.Pop() is not { } damage)
                return;
            if (damage.Ours)
                Finished((damage.Target, damage.HostId, damage.Health));
            else
                Undone(damage);
        });
        Scripts.scr_effect_update.After(context, call =>
        {
            _refreshing = Math.Max(0, _refreshing - 1);
            EffectRefreshed(call);
        });
        session.On<UnitMovedPacket>(ReceiveMove);
        session.On<UnitEffectPacket>(ReceiveEffect);
        session.On<UnitHitPacket>(ReceiveHit);
        session.On<EnemyAttackPacket>(ReceiveAttack);
        session.On<PlayerHitPacket>(ReceivePlayerHit);
        session.On<PlayerBlockPacket>(ReceiveBlock);
        session.On<PlayerMovedPacket>(ReceivePlayerMove);
        session.On<SummonAttackedPacket>(ReceiveSummonAttack);
        session.On<UnitKilledPacket>(ReceiveKill);
        session.On<HealthChangePacket>(ReceiveHealthChange);

        // A health-change text made in this game (scr_damage_info -> o_damage): tell the others in the same place, so they
        // see it on the same entity. Only the visual: no damage/heal, no game logic.
        context.OnCode("gml_Object_o_damage_Alarm_0", before: (self, _) =>
        {
            CaptureHealthChange(self);
            return false;
        });
    }

    public void Clear()
    {
        _attacks.Clear();
        _hitBy.Clear();
        _hostsAttack = 0;
        _refreshing = 0;
        _actions.Clear();
        _ourActions = 0;
        _damages.Clear();
        _standInHits.Clear();
        _blows.Clear();
        _absorbed.Clear();
        _theirHits.Clear();
        _justSwapped.Clear();
        _pendingAttacks.Clear();
        _showingHealthChange = false;
    }

    // Whether we run the place we're in with others (our units are the real ones), or follow whoever does (ours are copies).
    private bool Owning => _ownership.Role == AreaRole.Owner;
    private bool Following => _ownership.Role == AreaRole.Follower;

    // An action starting (whether it's our player's own), and the latest ending.
    private void Begin(bool ours)
    {
        bool counted = ours && Following;
        _actions.Push(counted);
        if (counted)
            _ourActions++;
    }

    private void End()
    {
        if (_actions.Count > 0 && _actions.Pop())
            _ourActions--;
    }

    // Whether an instance is our own player's character.
    // Damage starting (scr_simple_damage(target, amount), called as what deals it) to one of the owner's units - not
    // inside an attack on it already measured (its hit is the attack's). Ours (our player's, our summon's, their spell's
    // or skill's): sent to the owner. Anything else - a bleed or poison ticking, fire or acid underfoot, the place's own:
    // not ours to deal - the owner's copy takes it, in the owner's game, and we have its health from the roster.
    private (Instance, long, double, bool)? DamageStarted(ScriptCall call)
    {
        if (!Following || !_inSharedWorld() || call.Args.Length < 2 || Ours(call.Args[0]) is not var (target, hostId))
            return null;
        if (_attacks.Any(a => a is { } attack && attack.Target.Equals(target)))
            return null;
        bool ours = _ourActions > 0 || IsOursDeep(call.Self);
        return (target, hostId, target.Get("HP").AsReal, ours);
    }

    // Follower: damage that wasn't ours to one of the owner's units, undone - its health back as it was. Left, our copy
    // could die before the real one: the game killed it here ("Poacher dies", its XP) while the owner's lived on, and the
    // roster brought it back. A blow the unit's own cheat-death passive held up, though - it stands at one health, its
    // dying throw begun - isn't undone: the same blow lands on the real one, whose passive holds it the same way there,
    // and the two die of it together.
    private void Undone((Instance Target, long HostId, double Health, bool Ours) damage)
    {
        if (!damage.Target.Exists)
            return;
        if (_absorbed.RemoveAll(a => a.Target.Equals(damage.Target)) > 0)
            return;
        if (damage.Target.Get("HP").AsReal < damage.Health)
            damage.Target["HP"] = damage.Health;
    }

    // Follower: a blow (scr_simple_damage) starting on one of the owner's units - an attack's own hit included, whose
    // account the attack's Finished keeps - with its health before.
    private (Instance, long, double)? BlowStarted(ScriptCall call)
    {
        if (!Following || !_inSharedWorld() || call.Args.Length < 1 || Ours(call.Args[0]) is not var (target, hostId))
            return null;
        return (target, hostId, target.Get("HP").AsReal);
    }

    // Follower: the blow done. One that took the unit's health below one but left it at exactly one was held up by its
    // own cheat-death passive - the game clamps the health back inside the damage (scr_simple_damage broadcasts the
    // passives, o_enemy_pass_flesh_explosion and its kin set the health back to one) - and is a killing blow still:
    // sent as one, so the owner's real unit is brought below one health and its own passive takes over there.
    private void BlowFinished((Instance Target, long HostId, double Health) blow, GmValue dealt)
    {
        if (!blow.Target.Exists || dealt.Kind != GmKind.Real)
            return;
        double health = blow.Target.Get("HP").AsReal;
        if (blow.Health > 0 && health == 1 && blow.Health - dealt.AsReal <= 0)
            _absorbed.Add((blow.Target, blow.HostId));
    }

    // One of our stand-ins (a player's, or a summon's): the enemy-shaped object the game sees as a unit on its cell.
    private bool IsStandIn(Instance unit)
        => !unit.IsNone && unit.Exists && unit.Get("object_index").AsInt == _players.ObjectIndex;

    // Another player's stand-in (their character's, or a summon's): the slot it belongs to, or none - not a stand-in,
    // or our own.
    private int? StandInSlotOf(GmValue unit)
    {
        Instance target = Instance.Of(unit);
        if (target.IsNone || !target.Exists || target.Get("object_index").AsInt != _players.ObjectIndex)
            return null;
        GmValue slot = target.Get("mp_slot");
        if (slot.IsUndefined || slot.AsInt == _session.Slot)
            return null;
        return (int)slot.AsInt;
    }

    // Plain damage to another player's stand-in - the path a projectile, a spell or a thrown item takes, where
    // no scr_attack is called (AttackOnPlayer only sees attacks). Their stand-in is in the "Player" faction and has a
    // mp_slot; a summon's stand-in carries its summon's id as well. The damage is the game's final figure, worked out
    // against the stand-in, so it's that figure the player's own game takes. Whichever game the damage is dealt in
    // sends it: the owner's (its units, its player), or any other player's whose spell landed on a stand-in here.
    // Who dealt it decides what it takes: one of the place's units (a roster id, PvE - always sent, teamkill has no
    // say in it), or one of us (UnitId of -1, no roster id to name us by) - ours only when teamkill is on.
    private const long PlayerAttacker = -1;

    // Teamkill off: our own doing on another player's stand-in (their character's, or a summon's) - refused whole.
    // The damage such a blow works out was refused already (scr_damage_calculation above, so the callers deal none);
    // plain damage reaching the health regardless - a bleed or poison still ticking from before the setting moved,
    // say - is skipped here: no health off the stand-in, no flash, no reaction, nothing sent. PvE (one of the
    // place's units', or anything not ours) lands as ever.
    private bool StandInHitRefused(ScriptCall call)
        => Gm.InGame && _inSharedWorld() && !_allowTeamkill() && call.Args.Length >= 1
            && StandInSlotOf(call.Args[0]) is not null && IsOursDeep(call.Self);

    private (Instance, double, int, long, long)? StandInHitStarted(ScriptCall call)
    {
        if (!Gm.InGame || !_inSharedWorld() || call.Args.Length < 2)
            return null;
        Instance target = Instance.Of(call.Args[0]);
        if (target.IsNone || !target.Exists || target.Get("object_index").AsInt != _players.ObjectIndex)
            return null;
        GmValue slot = target.Get("mp_slot");
        if (slot.IsUndefined || slot.AsInt == _session.Slot)
            return null;
        GmValue summon = target.Get("mp_summon");
        long summonId = summon.IsUndefined ? -1 : (long)summon.AsReal;
        long unitId = AttackerId(call.Self) ?? PlayerAttacker;
        if (unitId == PlayerAttacker)
        {
            // (A player's doing: the owner's own spell, a follower's on a stand-in before them. Harm to another
            // player is theirs to permit - the setting of the hand that dealt it.)
            if (!IsOursDeep(call.Self) || !_allowTeamkill())
                return null;
        }
        return (target, target.Get("HP").AsReal, slot.AsInt, summonId, unitId);
    }

    // Which of our units dealt it: what called the damage, or what owns it (an arrow's shooter, a shell's caster, a
    // skill's). None for anything outside our roster - our own player, or another game's summon.
    private long? AttackerId(Instance source)
    {
        for (int depth = 0; depth < 4 && !source.IsNone && source.Exists; depth++)
        {
            Instance kept = Handles.Kept(source);
            if (kept.IsNone || !kept.Exists)
                return null;
            if (_areaUnits.SyncIdOf(kept) is { } unitId)
                return unitId;
            GmValue owner = kept.Get("owner");
            if (owner.IsUndefined)
                return null;
            source = Handles.Owner(owner);
        }
        return null;
    }

    // Owner: what the hit took off the stand-in goes to its player. The game may have put its effects on the stand-in;
    // they stay in this game, and the stand-in's health comes from its player's state every step anyway.
    private void SentToPlayer((Instance Target, double Health, int Slot, long SummonId, long UnitId) hit)
    {
        if (!hit.Target.Exists || !_session.Players.Any(p => p.Slot == hit.Slot))
            return;
        double damage = hit.Health - hit.Target.Get("HP").AsReal;
        if (damage <= 0)
            return;
        _session.Send(new PlayerHitPacket(hit.UnitId, (float)damage, hit.SummonId), hit.Slot);
        string on = hit.SummonId >= 0 ? $" on summon {hit.SummonId}" : "";
        string by = hit.UnitId == PlayerAttacker ? "from us" : $"from our unit {hit.UnitId}";
        _context.Log($"{_session.Players.First(p => p.Slot == hit.Slot).Name} took {damage} damage {by}{on}");
    }

    // Follower: damage a copy of the owner's is dealing to our own character or summon, outside the owner's unit's
    // attack replay (its blows are dealt here on purpose). The real unit's game deals the same damage and sends it as a
    // hit on us - a copy's own is that blow twice: undone here, its flash and number left. (A dying unit's own doing -
    // the blood golem's exploding, a retaliating passive's - lands on the real one's stand-in there, whose game sends
    // it on: held up or dying, the unit's blows come from its owner's game, never from our copy of it.)
    private (Instance, double)? OnUsStarted(ScriptCall call)
    {
        if (!Following || _hostsAttack > 0 || !_inSharedWorld() || call.Args.Length < 1)
            return null;
        Instance target = Instance.Of(call.Args[0]);
        if (target.IsNone || !target.Exists || !(IsOurPlayer(target) || SummonSync.IsOurs(target)) || !Theirs(call.Self))
            return null;
        return (target, target.Get("HP").AsReal);
    }

    private void OnUsUndone((Instance Target, double Health) hit)
    {
        if (hit.Target.Exists && hit.Target.Get("HP").AsReal < hit.Health)
            hit.Target["HP"] = hit.Health;
    }

    // Follower: whether what's dealing damage here is one of the owner's units, or something of theirs - a spell, a
    // projectile, an explosion of theirs (its owner, or its owner's owner).
    private bool Theirs(Instance source)
    {
        for (int depth = 0; depth < 4 && !source.IsNone && source.Exists; depth++)
        {
            Instance kept = Handles.Kept(source);
            if (kept.IsNone || !kept.Exists)
                return false;
            if (_areaUnits.OwnerIdOf(kept) is not null)
                return true;
            GmValue owner = kept.Get("owner");
            if (owner.IsUndefined)
                return false;
            source = Handles.Owner(owner);
        }
        return false;
    }

    // Whether an owner as the game keeps it (an instance, its id, or an object - Handles.Owner) is our player, our summon
    // or anything of theirs.
    internal static bool IsOursDeep(GmValue owner) => IsOursDeep(Handles.Owner(owner));

    // Whether something's ours: our player, our summon, or what one of them owns - a spell, a skill, a projectile (its
    // owner, or its owner's owner).
    internal static bool IsOursDeep(Instance thing)
    {
        for (int depth = 0; depth < 3 && !thing.IsNone && thing.Exists; depth++)
        {
            if (IsOurPlayer(thing))
                return true;
            GmValue owner = thing.Get("owner");
            if (owner.IsUndefined)
                return false;
            thing = Handles.Owner(owner);
        }
        return false;
    }

    // (A struct - the game makes some effects from a struct's method, which is then the call's self - is never ours:
    // Handles.Kept makes it none.)
    private static bool IsOurPlayer(Instance unit)
        => Handles.Kept(unit) is { IsNone: false } kept && kept.Exists
            && (OurPlayer.Instance is { IsNone: false } player && kept.Equals(player.Persist())
            // (Our summon's doing is ours, as our player's is: its caster's game runs it - SummonSync.)
            || SummonSync.IsOurs(kept));

    // ---- a follower's attacks ----

    // Follower: an attack starting - on one of the owner's units, its health now.
    private (Instance, long, double)? Started(ScriptCall call)
    {
        if (!Following || !_inSharedWorld() || call.Args.Length < 1)
            return null;
        Instance target = Instance.Of(call.Args[0]);
        if (target.IsNone || !target.Exists || _areaUnits.OwnerIdOf(target) is not { } hostId)
            return null;
        return Handles.Kept(target) is { IsNone: false } kept ? (kept, hostId, target.Get("HP").AsReal) : null;
    }

    // Follower: the attack done - what it took off the unit goes to the owner, and our copy stays alive till the owner
    // says otherwise. A killing blow the unit's own passive held up - it stands at one health, its dying throw begun -
    // is a killing blow still: the owner deals it in full, and the real unit's own passive takes over there.
    private void Finished((Instance Target, long HostId, double Health) attack)
    {
        if (!attack.Target.Exists)
            return;
        bool held = _absorbed.RemoveAll(a => a.Target.Equals(attack.Target)) > 0;
        double health = attack.Target.Get("HP").AsReal, damage = attack.Health - health;
        if (damage <= 0)
            return;
        bool killed = health <= 0 || held;
        if (killed)
            attack.Target["HP"] = 1;
        _session.Send(new UnitHitPacket(attack.HostId, (float)damage, killed), _ownership.Owner);
        _context.Log($"Hit the host's unit {attack.HostId}: {damage} damage"
            + (killed ? (held ? ", its own dying throw begun" : ", leaving it none") : ""));
    }

    // Owner: a follower's hit, dealt to our unit as the game deals damage (scr_simple_damage: the flash, its morale, its
    // reaction to being hit), from their stand-in - the unit's last attacker, so it turns on them, and its damage counted
    // against them. Left with none, it
    // dies in its next step.
    private void ReceiveHit(RemotePlayer from, UnitHitPacket hit)
    {
        if (!Owning || !Gm.InGame)
            return;
        Instance unit = _areaUnits.UnitOf(hit.UnitId);
        if (unit.IsNone)
        {
            _context.Log($"{from.Name} hit unit {hit.UnitId}, which isn't here any more");
            return;
        }
        if (!_hitBy.TryGetValue(hit.UnitId, out var hitters))
            _hitBy[hit.UnitId] = hitters = new();
        hitters.Add(from.Slot);
        Instance attacker = _players.UnitOf(from.Slot);
        if (!attacker.IsNone)
            unit["last_attacker"] = attacker;
        // (A killing blow is dealt in full: the copy's health and ours may differ by a rounding, and a unit its own
        // passive holds up - the blood golem's exploding countdown, a doom thrall's, a chainbound's unbreakable - must
        // be brought below one health for its own passive to take over: its dying throw, then its death, are the game's.)
        StoneForge.Combat.Hit(unit, hit.Killed ? Math.Max(hit.Damage, unit.Get("HP").AsReal) : hit.Damage, attacker);
        // (Counted against them as the game counts a hit's damage - scr_save_damage_received - so the unit weighs them
        // as it weighs our player choosing whom to fight: a follower hitting it from afar drew none of it, #47.)
        if (!attacker.IsNone && unit.Exists)
            Game.CallScript("scr_save_damage_received", unit, attacker, hit.Damage);
        // (Their copy had no health left: neither has ours. Left with one, the unit's own doing held it up - a
        // cheat-death passive's, or a KO'd NPC's - and its dying throw is the game's own to run here: not forced.)
        if (hit.Killed && unit.Exists && unit.Get("HP").AsReal > 1)
            unit["HP"] = 0;
        _context.Log($"{from.Name} hit unit {hit.UnitId} ({Gm.ObjectGetName(unit.Get("object_index").AsInt)}): {hit.Damage} damage, "
            + $"{unit.Get("HP").AsReal} health left");
    }

    // ---- the owner's units attacking followers ----

    // Owner: one of our units attacking a player's stand-in - not resolved here (the stand-in has none of their stats):
    // sent to their game, and the unit's turn goes on as the attack would have taken it.
    private bool AttackOnPlayer(ScriptCall call, out PendingAttack? pending)
    {
        pending = null;
        if (!Owning || call.Args.Length < 1)
            return false;
        Instance target = Instance.Of(call.Args[0]);
        if (target.IsNone || !target.Exists || target.Get("object_index").AsInt != _players.ObjectIndex)
            return false;
        Instance attacker = call.Self;
        // (Our own hand - our player's or our summon's blow at them: ours to roll, as the game rolls it against any
        // enemy - PR #99's way. It resolves here, and FriendlyFire sends what it did to their game; teamkill off,
        // the damage is refused whole in scr_damage_calculation and nothing is sent. Another hand's attack - one of
        // the place's units' - stays the PvE replay it is.)
        if (IsOursDeep(attacker))
            return false;
        // (As scr_attack starts: nothing dealt yet, and the attacker's turn taken - unless it's a forced attack.)
        attacker["attack_result"] = "";
        attacker["is_deal_damage"] = false;
        if (!attacker.Get("force_attack").AsBool)
            Units.EndTurn(attacker);
        // (The swing the skipped attack would have shown: the attacker turns to the target, and the hit's
        // deformation wobbles them both - the stand-in away from the blow, the attacker with it. Without this,
        // an attack on a client read on this screen as the enemy standing still. The deformation reads the
        // target's own attack fields - a stand-in's are only its player's game's to have made - so any it
        // hasn't are put in as the game's rest state first.)
        Game.CallScript("scr_setside", attacker, target);
        if (target.Get("attack_result").IsUndefined)
            target.Set("attack_result", "");
        if (target.Get("DamageType").IsUndefined)
            target.Set("DamageType", "");
        if (target.Get("diss").IsUndefined)
            target.Set("diss", 0.0);
        if (target.Get("unitAttackDiss").IsUndefined)
            target.Set("unitAttackDiss", 0.0);
        if (target.Get("drawdir").IsUndefined)
            target.Set("drawdir", 0.0);
        Game.CallScript("scr_hit_deformation", target, attacker);
        call.Result = 0;
        GmValue slot = target.Get("mp_slot");
        if (slot.IsUndefined || _areaUnits.SyncIdOf(attacker) is not { } unitId)
            return true;
        GmValue summon = target.Get("mp_summon");
        long summonId = summon.IsUndefined ? -1 : (long)summon.AsReal;
        pending = new PendingAttack
        {
            Slot = slot.AsInt,
            SummonId = summonId,
            UnitId = unitId,
        };
        return true;
    }

    // The attack call has finished: send the client the packet that replays the attack. The skill lines
    // our game made for it go on a FrameLogPacket, not here.
    private void SendAttack(PendingAttack attack)
    {
        if (attack.SummonId >= 0)
            _session.Send(new SummonAttackedPacket(attack.UnitId, attack.SummonId), attack.Slot);
        else
            _session.Send(new EnemyAttackPacket(attack.UnitId), attack.Slot);
    }

    // Follower: one of the owner's units attacks us - our copy of it attacks our character, as a forced attack (its turn
    // is the owner's; ours aren't run here).
    private void ReceiveAttack(RemotePlayer from, EnemyAttackPacket attack)
    {
        if (!Following || from.Slot != _ownership.Owner || !_inSharedWorld() || !Gm.InGame)
            return;
        Instance unit = _areaUnits.LocalOf(attack.UnitId), player = OurPlayer.Instance;
        if (unit.IsNone || player.IsNone)
        {
            _context.Log($"The host's unit {attack.UnitId} attacked us, but {(unit.IsNone ? "we've no copy of it" : "we've no character")}");
            return;
        }
        _hostsAttack++;
        try
        {
            // The replay's own "attack" line isn't the owner's skill line - the owner's real lines arrive on a
            // FrameLogPacket. Suppress capture so the replay's line isn't captured and re-sent as an echo. And the
            // replay's sounds are the attack's - the owner's game skipped its own attack (AttackOnPlayer), so it
            // heard none of them: forward each as it's made, and the owner hears its unit's attack after all.
            using (_frameLog.SuppressCapture())
            using (_sounds.ForwardReplay())
                _frameLog.ReplayWithoutLog(() => StoneForge.Combat.Attack(unit, player, forced: true));
        }
        finally { _hostsAttack--; }
    }

    // Caster: one of the owner's units attacks our summon - our copy of it attacks the real summon, as it attacks us.
    private void ReceiveSummonAttack(RemotePlayer from, SummonAttackedPacket attack)
    {
        if (!Following || from.Slot != _ownership.Owner || !_inSharedWorld() || !Gm.InGame)
            return;
        Instance unit = _areaUnits.LocalOf(attack.UnitId), summon = Instance.FromId((int)attack.SummonId);
        if (unit.IsNone || !summon.Exists || !SummonSync.IsOurs(summon))
            return;
        _hostsAttack++;
        try
        {
            // (Its sounds forwarded as the attack on us is: the owner's game skipped its own.)
            using (_frameLog.SuppressCapture())
            using (_sounds.ForwardReplay())
                _frameLog.ReplayWithoutLog(() => StoneForge.Combat.Attack(unit, summon, forced: true));
        }
        finally { _hostsAttack--; }
    }

    // One of the others hit us (or our summon) with a projectile, a spell or a thrown item - no attack was made, so
    // there's nothing to replay: they send the damage their game worked out, and our real character takes it, as the
    // stand-in would have if it had our health and armour. Two kinds of hand: one of the place's units (a roster id -
    // the owner's game, PvE, always taken), or another player's own doing (UnitId of -1: their character, or something
    // of theirs - harm, taken only when our teamkill setting permits it). Not sent back: we're not a unit of theirs.
    private void ReceivePlayerHit(RemotePlayer from, PlayerHitPacket hit)
    {
        if (!_inSharedWorld() || !Gm.InGame)
            return;
        if (hit.UnitId == PlayerAttacker && !_allowTeamkill())
            return;
        Instance unit = hit.UnitId == PlayerAttacker ? _players.UnitOf(from.Slot) : _areaUnits.LocalOf(hit.UnitId);
        Instance target = hit.SummonId >= 0 ? Instance.FromId((int)hit.SummonId) : OurPlayer.Instance;
        if (unit.IsNone || target.IsNone || !target.Exists
            || (hit.SummonId >= 0 && !SummonSync.IsOurs(target)))
            return;
        // A dodged or blocked spell has no damage still to apply, but its cast and miss are part of the log.
        if (hit.Damage > 0 && target.Get("HP").AsReal > 0)
        {
            // Who hit us, as the owner's game has it: the unit we run here, not their instance id.
            target["last_attacker"] = unit;
            _hostsAttack++;
            try
            {
                // Suppress capture so the replay's line isn't captured and re-sent as an echo; the owner's real lines
                // arrive on a FrameLogPacket.
                using (_frameLog.SuppressCapture())
                    _frameLog.ReplayWithoutLog(() => StoneForge.Combat.Hit(target, hit.Damage, unit));
                _context.Log($"Hit by {(hit.UnitId == PlayerAttacker ? from.Name : $"unit {hit.UnitId} (the owner's)")} "
                    + $"without an attack: {hit.Damage} damage"
                    + $"{(hit.SummonId >= 0 ? $" on summon {hit.SummonId}" : "")}");
            }
            finally { _hostsAttack--; }
        }
    }

    // Another player's attack was blocked by our stand-in in their game: our real character spent the same
    // Block_Power. Refused when our teamkill setting is off - nothing of theirs may land on us to block.
    private void ReceiveBlock(RemotePlayer from, PlayerBlockPacket block)
    {
        if (!_inSharedWorld() || !Gm.InGame || !_allowTeamkill())
            return;
        Instance player = OurPlayer.Instance;
        if (player.IsNone || !player.Exists)
            return;
        player["Block_Power"] = block.BlockPower;
        _context.Log($"{from.Name} made us block, Block_Power {block.BlockPower}");
    }

    // ---- a movement spell taking another player along ----

    // Player: a movement spell swapped our stand-in in another player's game - our real character is moved to the cell our
    // stand-in went to (a teleport, as the swap is). Sent whatever the teamkill setting is: these spells trade places,
    // they don't harm; our own state sync carries the move to everyone else.
    private void ReceivePlayerMove(RemotePlayer from, PlayerMovedPacket move)
    {
        if (!_inSharedWorld() || !Gm.InGame)
            return;
        Instance player = OurPlayer.Instance;
        if (player.IsNone || !player.Exists)
            return;
        Cell cell = move.Cell;
        Game.CallScript("scr_invisible_teleport", player, cell.Center.X, cell.Center.Y);
        _context.Log($"{from.Name} swapped us to {cell}");
    }

    // ---- what else a follower's actions do to the owner's units ----

    // Follower: one of the owner's units, as our action left it - ours to send, or not (null): the roster's own doing, the
    // owner's unit's own attack, or not one of the owner's.
    private (Instance Copy, long HostId)? Ours(GmValue unit) => Ours(Instance.Of(unit));

    // A traced spell running here: whose it is, and whether we follow the place's owner - its moves and effects go to the
    // owner only if both.
    private void Trace(string spell, Instance self, bool ours)
    {
        if (_session.Mode != Session.SessionMode.Client)
            return;
        string owner = self.IsNone || !self.Exists ? "none" : self.Get("owner") is var o && o.IsUndefined ? "undefined" : Instance.Of(o) is { IsNone: false } i && i.Exists ? Gm.ObjectGetName(i.Get("object_index").AsInt) : o.ToString();
        _context.Log($"{spell}: its owner {owner}, ours {ours}, our role here {_ownership.Role}, actions under way {_actions.Count} (ours {_ourActions})");
    }

    // Why a unit isn't one of the owner's to send what's done to it, for the trace.
    private string NotOursWhy(Instance copy)
    {
        if (!Following) return $"we're not following here (role {_ownership.Role})";
        if (_areaUnits.Applying) return "the owner's roster was being applied";
        if (_hostsAttack > 0) return "inside the owner's unit's attack";
        if (!_inSharedWorld()) return "not in the shared world";
        copy = Handles.Kept(copy);
        if (copy.IsNone || !copy.Exists) return "no such unit";
        return $"{Gm.ObjectGetName(copy.Get("object_index").AsInt)} isn't one of the owner's (no sync id)";
    }

    private (Instance Copy, long HostId)? Ours(Instance copy)
    {
        if (!Following || _areaUnits.Applying || _hostsAttack > 0 || !_inSharedWorld())
            return null;
        // (A struct isn't a unit: nothing of the owner's - Handles.Kept.)
        copy = Handles.Kept(copy);
        if (copy.IsNone || !copy.Exists || _areaUnits.OwnerIdOf(copy) is not { } hostId)
            return null;
        return (copy, hostId);
    }

    // Follower: scr_change_coordinat(x, y, unit = self...) put one of the owner's units on another cell - a knockback, a
    // pull: the owner moves the real one there.
    private void CoordinatesChanged(ScriptCall call)
    {
        Instance unit = call.Args.Length > 2 && !call.Args[2].IsUndefined ? Instance.Of(call.Args[2]) : call.Self;
        // A movement spell (Planar Exchange, a Wormhole's teleport) moved a player's stand-in: tell that player to move
        // their real character - wherever the spell ran (the owner's mark ticks on their machine, not the follower's).
        if (_tracing > 0)
        {
            GmValue slot = unit.Get("mp_slot");
            if (!slot.IsUndefined && unit.Get("mp_summon").IsUndefined)
            {
                Cell moved = Units.CellOf(unit);
                _session.Send(new PlayerMovedPacket((short)moved.X, (short)moved.Y), slot.AsInt);
                _context.Log($"Told player {slot.AsInt} their character was moved to {moved}");
                return;
            }
        }
        if (_ourActions == 0)
        {
            if (_tracing > 0 && !OurPlayer.Instance.Equals(Handles.Kept(unit).Persist()))
                _context.Log("  a move not sent: not our action here");
            return;
        }
        if (Ours(unit) is not var (copy, hostId))
        {
            if (_tracing > 0 && !OurPlayer.Instance.Equals(Handles.Kept(unit).Persist()))
                _context.Log("  a move not sent: " + NotOursWhy(unit));
            return;
        }
        Cell cell = Units.CellOf(copy);
        _areaUnits.Moved(copy, cell);
        _session.Send(new UnitMovedPacket(hostId, (short)cell.X, (short)cell.Y, Swap: _swapping > 0), _ownership.Owner);
        _context.Log($"Moved the host's unit {hostId} to {cell}{(_swapping > 0 ? " (a swap)" : "")}");
    }

    // Follower: scr_effect_create(effect, duration, target, owner, stage...) put an effect on one of the owner's units: the
    // owner puts it on the real one. (Made inside a refresh: sent as the refresh.)
    private void EffectCreated(ScriptCall call)
    {
        if (_tracing > 0 && call.Args.Length >= 3)
            _context.Log($"  {Gm.ObjectGetName(call.Args[0].AsInt)} made: result {(Instance.Of(call.Result).IsNone ? "none" : "an effect")}, "
                + $"in a refresh {_refreshing > 0}, ours {_ourActions > 0 || (call.Args.Length > 3 && IsOursDeep(call.Args[3]))}, "
                + (Ours(call.Args[2]) is null ? "not sent: " + NotOursWhy(Instance.Of(call.Args[2])) : "the owner's unit"));
        if (_refreshing > 0 || call.Args.Length < 3 || Instance.Of(call.Result).IsNone)
            return;
        // (Ours: inside our action, or given by something of ours - our player, our summon, their spell or skill.)
        bool ourOwn = (call.Args.Length > 3 && IsOursDeep(call.Args[3])) || IsOursDeep(call.Self);
        // (On another player's stand-in - ours or not, nothing is sent: a status effect a player's doing puts on one
        // stays in this game, as the PR has it. Their real character wears what their game's state sync carries.)
        if ((_ourActions == 0 && !ourOwn) || Ours(call.Args[2]) is not var (copy, hostId))
            return;
        string name = Gm.ObjectGetName(call.Args[0].AsInt);
        double stage = call.Args.Length > 4 && !call.Args[4].IsUndefined ? call.Args[4].AsReal : 1;
        SendEffect(copy, hostId, name, call.Args[1].AsReal, stage, refresh: false);
    }

    // Follower: scr_effect_update(effect, target, duration, stacks) refreshed an effect on one of the owner's units (or
    // made it): the owner does the same to the real one.
    private void EffectRefreshed(ScriptCall call)
    {
        // (A refresh of ours on another player's stand-in: nothing sent - as with a new effect, it stays in this game.)
        if ((_ourActions == 0 && !IsOursDeep(call.Self)) || call.Args.Length < 3 || Ours(call.Args[1]) is not var (copy, hostId))
            return;
        string name = Gm.ObjectGetName(call.Args[0].AsInt);
        double stacks = call.Args.Length > 3 && !call.Args[3].IsUndefined ? call.Args[3].AsReal : 1;
        SendEffect(copy, hostId, name, call.Args[2].AsReal, stacks, refresh: true);
    }

    private void SendEffect(Instance copy, long hostId, string name, double duration, double stage, bool refresh)
    {
        _areaUnits.EffectsChanged(copy);
        _session.Send(new UnitEffectPacket(hostId, name, (float)duration, (float)stage, refresh), _ownership.Owner);
        _context.Log($"{(refresh ? "Refreshed" : "Put")} {name} ({duration}) on the host's unit {hostId}");
    }

    // Owner: a follower's action moved one of our units (in their game) - it's moved there here, onto that cell if it's
    // free (if it isn't, it stays, and our roster puts theirs back).
    private void ReceiveMove(RemotePlayer from, UnitMovedPacket move)
    {
        if (!Owning || !Gm.InGame)
            return;
        Instance unit = _areaUnits.UnitOf(move.UnitId);
        if (unit.IsNone)
            return;
        if (move.Swap && Swapped(unit, move.Cell))
        {
            _context.Log($"{from.Name} swapped unit {move.UnitId} onto {move.Cell}");
            return;
        }
        if (!Units.CanTake(unit, move.Cell))
        {
            _context.Log($"{from.Name} moved unit {move.UnitId} to {move.Cell}, which isn't free here");
            return;
        }
        // (Before the move lands: a unit adjacent to us that moves triggers our attack of opportunity - the
        // game's movement code would have run it on the owner's game, whose own adjacency check is its own
        // player. The script's own rules decide: the chance, our locks, its combat with us. Then the move
        // lands, grids only, as it does.)
        Instance me = OurPlayer.Instance;
        if (me.Exists && Game.CallScript("scr_tile_distance", default, unit.Get("id"), me.Get("id")).AsReal <= 1)
            Game.CallScript("scr_penalty_player_attack", unit);
        Units.Move(unit, move.Cell);
        // scr_change_coordinat marks a forced move, but Units.Move deliberately
        // only updates the grids. Interrupt work/sleep/custom animation here as
        // the knockback did on the acting client, without replaying its damage.
        unit["force_stop"] = true;
        unit["is_moving"] = true;
        Game.CallScript("scr_enemy_stop_animation", unit);
        _context.Log($"{from.Name} moved unit {move.UnitId} to {move.Cell}");
    }

    // Owner: a follower's swap (Planar Exchange) put one of our units on a cell someone's on here - the other one it traded
    // with, not moved here yet (their player's stand-in, until its next state; or our unit, the swap's second move to
    // come): the two trade places, as they did there. Both snapped (a teleport). false: nobody's there to trade with - a
    // plain move. (A big unit - more than one cell - isn't swapped by the spell.)
    private bool Swapped(Instance unit, Cell cell)
    {
        Instance other = Units.At(cell);
        if (other.IsNone || !other.Exists || other.Equals(unit.Persist()) || Units.Current() is not { } grids
            || !Gm.ObjectIsAncestor(other.Get("object_index").AsInt, (int)GameObjectId.o_unit)
            || other.Get("is_poly_cell").AsBool || unit.Get("is_poly_cell").AsBool)
            return false;
        Cell from = Units.CellOf(unit);
        Units.Move(other, from, grids, poly: false, snap: true);
        Units.Move(unit, cell, grids, poly: false, snap: true);
        // (Moving off it cleared its cell in the collision grid - where the other one stands now.)
        Game.CallScript("scr_collision_add_enemy", grids.Controller, grids.Collisions, from.X, from.Y);
        // (Its player's stand-in, told its old cell again - a stale state - would move back onto it, and MakeWay push it
        // aside: not for a moment.)
        _justSwapped[unit.Persist()] = Environment.TickCount64 + SwappedKeepMs;
        foreach (Instance moved in new[] { unit, other })
        {
            // (Our area's units: a player's stand-in has no AI to stop.)
            if (_areaUnits.SyncIdOf(moved) is null)
                continue;
            moved["force_stop"] = true;
            moved["is_moving"] = true;
            Game.CallScript("scr_enemy_stop_animation", moved);
        }
        return true;
    }

    // Owner: whether a unit was just put somewhere by a follower's swap (Planar Exchange) - PlayerManager's MakeWay
    // leaves it, until the follower's fresh state has their stand-in where the swap put it.
    public bool JustSwapped(Instance unit)
        => _justSwapped.TryGetValue(unit.Persist(), out long until) && Environment.TickCount64 < until;

    // Owner: a follower's action put an effect on one of our units (in their game) - put on the real one as the game puts
    // one (with its immunities, the target's fortitude), from their stand-in: a new one, or a refresh.
    private void ReceiveEffect(RemotePlayer from, UnitEffectPacket effect)
    {
        if (!Owning || !Gm.InGame)
            return;
        Instance unit = _areaUnits.UnitOf(effect.UnitId);
        if (unit.IsNone)
            return;
        // (The duration is the sender's game's word - the "Status length" rule's work done there: held, so ours
        // doesn't stretch it again.)
        using (StatusLength.Hold())
        {
            if (effect.Refresh)
                UnitEffects.Refresh(effect.Effect, unit, effect.Duration, (int)effect.Stage);
            else
                UnitEffects.Create(effect.Effect, unit, effect.Duration, _players.UnitOf(from.Slot), effect.Stage);
        }
        // (A player's effect on it: their part in its death, should it die of it.)
        if (!_hitBy.TryGetValue(effect.UnitId, out var hitters))
            _hitBy[effect.UnitId] = hitters = new();
        hitters.Add(from.Slot);
        _context.Log($"{from.Name} put {effect.Effect} ({effect.Duration}) on unit {effect.UnitId}{(effect.Refresh ? " (a refresh)" : "")}");
    }

    // ---- health change text ----

    // A floating damage or healing text made here: send it to the others in the same place, at the entity it belongs to,
    // in the game's own style (text, color, crit). The sender already sees it locally; packets don't echo back.
    private void CaptureHealthChange(Instance self)
    {
        if (_showingHealthChange || !_session.Connected || !_inSharedWorld() || !Gm.InGame || self.IsNone || !self.Exists)
            return;
        if (self.Get("mp_remote").AsBool)
            return;
        if (OurPlayer.State()?.Place is not { } place)
            return;

        string text = DamageTextValue(self.Get("damage"));
        if (text.Length == 0 || text == "0")
            return;
        bool crit = self.Get("crit_effect").AsBool;
        int color = self.Get("col_dmg").IsUndefined ? 16777215 : self.Get("col_dmg").AsInt;
        if (TryDamageTarget(self.Get("x").AsReal, self.Get("y").AsReal, crit, out var target))
        {
            // (Every game shows every other game's health-change texts: a hit applied from a packet - Combat.Hit - makes
            // no text of its own, so the sender's broadcast is the one number there is. Only an attack replayed here makes
            // one, and then the attacker's game skipped that attack and sent none.)
            _session.Send(new HealthChangePacket(place, target.Kind, target.UnitId, target.PlayerSlot, target.BreakableKey, text, crit, color));
        }
    }

    private static string DamageTextValue(GmValue damage)
    {
        if (damage.IsUndefined)
            return "";
        if (damage.Kind == GmKind.String)
            return damage.AsString;
        if (damage.Kind == GmKind.Real)
            return Math.Round(damage.AsReal).ToString(CultureInfo.InvariantCulture);
        return damage.ToString();
    }

    private bool TryDamageTarget(double x, double y, bool crit, out (byte Kind, long UnitId, byte PlayerSlot, string BreakableKey) target)
    {
        // scr_damage_info makes o_damage at (target.x [+ jitter], target.y - 26 [- crit offset]).
        double ty = y + 26 + (crit ? 20 : 0);
        Instance best = default;
        double bestScore = double.MaxValue;

        if (OurPlayer.Instance is { IsNone: false } mine && mine.Exists)
            ConsiderDamageTarget(mine, x, ty, ref best, ref bestScore);
        foreach (Instance unit in Instances.All(GameObjectId.o_enemy))
            ConsiderDamageTarget(unit, x, ty, ref best, ref bestScore);
        foreach (Instance stuff in Instances.All(GameObjectId.o_stuff))
            if (stuff.Get("can_broke").AsBool || IsGrave(stuff))
                ConsiderDamageTarget(stuff, x, ty, ref best, ref bestScore);

        if (!best.IsNone && bestScore <= 3600)
        {
            if (OurPlayer.Instance is { IsNone: false } local && best.Equals(local.Persist()))
            {
                target = (HealthChangePacket.Player, 0, (byte)_session.Slot, "");
                return true;
            }
            int obj = best.Get("object_index").AsInt;
            if (obj == _players.ObjectIndex && !best.Get("mp_slot").IsUndefined)
            {
                target = (HealthChangePacket.Player, 0, (byte)best.Get("mp_slot").AsInt, "");
                return true;
            }
            if (_areaUnits.SyncIdOf(best) is { } ownerId)
            {
                target = (HealthChangePacket.Unit, ownerId, 0, "");
                return true;
            }
            if (_areaUnits.OwnerIdOf(best) is { } hostId)
            {
                target = (HealthChangePacket.Unit, hostId, 0, "");
                return true;
            }
            if (obj == (int)GameObjectId.o_interactive_grave_abstract || Gm.ObjectIsAncestor(obj, (int)GameObjectId.o_interactive_grave_abstract) || best.Get("can_broke").AsBool)
            {
                target = (HealthChangePacket.Breakable, 0, 0, BreakableKey(best));
                return true;
            }
        }

        target = default;
        return false;
    }

    private static void ConsiderDamageTarget(Instance candidate, double x, double y, ref Instance best, ref double bestScore)
    {
        if (candidate.IsNone || !candidate.Exists)
            return;
        double dx = candidate.Get("x").AsReal - x;
        double dy = candidate.Get("y").AsReal - y;
        double score = dx * dx + dy * dy;
        if (score < bestScore)
        {
            bestScore = score;
            best = candidate.Persist();
        }
    }

    private static bool IsGrave(Instance stuff)
    {
        int obj = stuff.Get("object_index").AsInt;
        return obj == (int)GameObjectId.o_interactive_grave_abstract || Gm.ObjectIsAncestor(obj, (int)GameObjectId.o_interactive_grave_abstract);
    }

    private static string BreakableKey(Instance stuff)
        => $"{Gm.ObjectGetName(stuff.Get("object_index").AsInt)}_{Math.Floor(stuff.Get("x").AsReal)}_{Math.Floor(stuff.Get("y").AsReal)}";

    private void ReceiveHealthChange(RemotePlayer from, HealthChangePacket packet)
    {
        if (!Gm.InGame || !_inSharedWorld() || OurPlayer.State()?.Place != packet.Place)
            return;
        // (Shown as it comes: the hit itself was applied - or skipped - elsewhere, and a hit applied here from a packet
        // makes no text of its own, so this is the one number there is for it in this game.)

        Instance target = packet.Kind switch
        {
            HealthChangePacket.Unit => Owning ? _areaUnits.UnitOf(packet.UnitId) : _areaUnits.LocalOf(packet.UnitId),
            HealthChangePacket.Player => packet.PlayerSlot == _session.Slot ? OurPlayer.Instance : _players.UnitOf(packet.PlayerSlot),
            HealthChangePacket.Breakable => FindBreakable(packet.BreakableKey),
            _ => default
        };
        if (target.IsNone || !target.Exists)
            return;

        _showingHealthChange = true;
        try
        {
            Instance created = Instance.Of(Game.CallScript("scr_damage_info", default, target, packet.Text, packet.Crit, packet.Color));
            if (!created.IsNone && created.Exists)
                created["mp_remote"] = true;
        }
        finally
        {
            _showingHealthChange = false;
        }
    }

    private static Instance FindBreakable(string key)
    {
        foreach (Instance stuff in Instances.All(GameObjectId.o_stuff))
        {
            if (!stuff.Get("can_broke").AsBool && !(stuff.Get("object_index").AsInt == (int)GameObjectId.o_interactive_grave_abstract
                || Gm.ObjectIsAncestor(stuff.Get("object_index").AsInt, (int)GameObjectId.o_interactive_grave_abstract)))
                continue;
            if (BreakableKey(stuff) == key)
                return stuff;
        }
        return default;
    }

    // ---- kills ----

    // Owner: one of our units killed (no health left, and a full destroy: its corpse and loot). When any player took part -
    // a follower hit it, or we did as the game counts it (in its damage list, or its last attacker) - its XP is shared, as
    // the GML version shared it: every follower in our place within 20 tiles of it gets its own (UnitKilledPacket), and we
    // get ours from the game's own death code - counted in its damage list if only followers hit it.
    private void Destroyed(Instance unit)
    {
        if (!Owning || _areaUnits.SyncIdOf(unit) is not { } unitId)
            return;
        _hitBy.Remove(unitId, out var hitters);
        if (unit.Get("HP").AsReal > 0 || !unit.Get("is_full_destroy").AsBool)
            return;
        Instance player = OurPlayer.Instance;
        bool weTookPart = !player.IsNone
            && (StoneForge.Combat.DamageShare(unit, player) > 0
                || Instance.Of(unit.Get("last_attacker")).Equals(player.Persist()));
        if ((hitters == null || hitters.Count == 0) && !weTookPart)
            return;
        Cell cell = Units.CellOf(unit);
        if (!weTookPart && !player.IsNone)
            StoneForge.Combat.AddDamageShare(unit, player);
        string? here = OurPlayer.State()?.Place;
        foreach (var other in _session.Players)
            if (other.State is { } state && state.Place == here
                && state.Cell.DistanceTo(cell) <= KillXpReach)
                _session.Send(new UnitKilledPacket(unitId), other.Slot);
    }

    // Follower: a unit was killed near us, with a player's part in it - its XP is ours too, as the game gives it (o_enemy's Destroy): its gain_xp, less for a
    // weaker tier than our level, through scr_get_XP; logged as the game logs a kill.
    private void ReceiveKill(RemotePlayer from, UnitKilledPacket kill)
    {
        if (!Following || from.Slot != _ownership.Owner || !Gm.InGame)
            return;
        Instance unit = _areaUnits.LocalOf(kill.UnitId);
        if (unit.IsNone)
        {
            _context.Log($"The host's unit {kill.UnitId} was killed near us, but we've no copy of it for its XP");
            return;
        }
        double gained = StoneForge.Player.GiveXp(StoneForge.Player.KillXp(unit), killed: unit);
        _context.Log($"Killed the host's unit {kill.UnitId}: {gained} XP");
    }
}
