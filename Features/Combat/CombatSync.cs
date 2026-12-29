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
// (A unit's own step - scr_turn, where the game's penalty attack on it leaving melee range is rolled: a unit of
// ours that takes one is marked for the roster, so a follower replays its attack of opportunity only for a
// unit's own step, never for a knockback's displacement.)
[assembly: HookScript(nameof(Scripts.scr_turn))]
// Damage dealt any way but an attack - a skill's or spell's (scr_skill_damage, scr_damage_with_calc), a summon's, a
// throw's - all comes off a unit's health here: a follower's own, to one of the owner's units, goes to the owner.
[assembly: HookScript(nameof(Scripts.scr_simple_damage))]
// The damage a blow works out against its target - scr_skill_damage and scr_damage_with_calc read it, and so do the
// attack's outcomes (scr_attack_result_hit and its kin): with teamkill off, a player's own doing on another player's
// stand-in is refused here, before anything is worked out and while there's nothing yet to show for it.
[assembly: HookScript(nameof(Scripts.scr_damage_calculation))]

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
//   so those hits get there at all - while its click event is skipped, not something our player can click and attack
//   (teamkill on, the click event runs and they can be).
// - The floating damage and healing text (scr_damage_info) is shared too: it's only the game's own text at the entity
//   it belongs to, never damage or another action. A text made by a hit we just applied in another game stays there, so
//   one hit shows one number, not the sender's and the receiver's.
// - Kills: XP is shared. When a unit any player took part in dies on the owner, every player in that place within 20
//   tiles gets its XP - a follower's game works it out from its copy of the unit as the game does (o_enemy's Destroy), and
//   the owner's comes from the game's own death code. A player's own kill also answers to its kill's triggers - the
//   skills that reward a kill (o_headshot's and its kin, reading the target dead where the blow lands) and the passives
//   and states a kill sets off (triumph, heroism and its kin) - and the owner's game skips them on a follower's kill, its
//   last_attacker being the follower's stand-in, no player to it: the follower's game runs them on its own kill, leaving
//   its copy dead of it (marked, its death sequence skipped, a crit death's blow_after_blow taken on the copy's step)
//   till the owner's roster takes it.
// - A unit its own passive holds up or restores - the blood golem's exploding countdown, a doom thrall's, a chainbound's
//   unbreakable, a KO'd NPC (held at one health for its dying throw), the zombie's back from the dead (restored whole):
//   a killing blow dealt it from here is still sent as one, with the blow's own damage, dealt in full on the owner so the
//   real unit's own passive takes over there and says whether it lives - its dying throw, then its death, or its standing
//   back up. The copy stands at what the blow or its own doing left it, one health or whole, till the roster says
//   otherwise, and what the copy's dying throw deals to us here is undone: the real one's game deals the same and sends
//   it as a hit on us. A copy dies only of a blow sent as a killing one (a true kill, above); a blow left it with no
//   health and none to send - one we couldn't attribute, inside a replayed attack's window or a roster going in - it
//   stands at one health till the roster does, for the owner's word to be the one on whether it lives or dies (a copy
//   dead here while its real one stood there, on its own passive's roll, was the desync - and the Destroy event's crash
//   with it).
// - Skills' and spells' damage: whatever a follower's own doing takes off one of the owner's units by the game's damage
//   (scr_simple_damage - where every skill, spell, summon and thrown hit ends; an attack's own hit is counted above) - its
//   source our player, our summon, or anything of theirs (the spell, the skill, the projectile: its owner) - goes to the
//   owner as a hit, as an attack's does. The effects such things put on it go too: theirs, not only an attack's.
// - Players harming players: the same paths, watched wherever the harm lands (a stand-in of theirs in our game). One of
//   the place's units' doing is PvE and always goes to the player it reached; a player's own doing goes only when the
//   "Allow teamkill" setting is on, at the hand that dealt it and refused by a receiver whose setting is off. Its
//   damage goes as a hit whose attacker is -1 (a player, no roster id to name); a status effect as its own packet.
//   With the setting on a player is also a target like any enemy - but only in the game's attack-select mode
//   (global.attack_mode_on: the ATTACK_MODE key - Ctrl by default - or the aggressive stance): in it their stand-in's
//   click events run (a melee blow at them, a ranged shot locked onto the cell they stand on) and the attack is rolled
//   here in full - the hand's game has the weapon, the skill and the crit - its damage and effects going to their game
//   as a spell's do; the stand-in wears the game's attack highlight while the mode is held (PlayerManager's Draw - the
//   game's own can't, the stand-in's look is never its compositor's to copy). Out of the mode, or with the setting
//   off, the stand-in's click events are skipped again and an attack on them is stopped here, as it always was - and
//   what lands without an attack (a skill, a spell, a throw) works no damage out on the stand-in either: the
//   calculation is refused and plain damage skipped, so no number shows and nothing comes off it.
// - Movement spells (Wormhole, Planar Exchange) take another player along whatever the setting is: where the spell
//   moved their stand-in, they're told, and their game puts their real character there (their state carries it on).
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
    // Block_Power of our player and summons at the start of each replayed attack (for nested attacks/counterattacks).
    // Key: instance id of player/summon, Value: stack of Block_Power values (one per nested replayed attack).
    private readonly Dictionary<int, Stack<float>> _replayBlockPower = new();
    // Follower: our player's own action under way - its attack, or a knockback it owns (each pushed as whether it's ours:
    // they nest) - while what it does to the owner's units is ours to send.
    private readonly Stack<bool> _actions = new();
    // Follower: damage being dealt (scr_simple_damage) to one of the owner's units - each with its health before, and
    // whether it's ours (sent to the owner) or not (undone here: the owner's own copy takes it) - or null, any other.
    private readonly Stack<(Instance Target, long HostId, double Health, bool Ours)?> _damages = new();
    // Follower: every blow (scr_simple_damage) landing on one of the owner's units, each with its health before - an
    // attack's own hit included, whose account the attack's Finished keeps - or null, any other.
    private readonly Stack<(Instance Target, long HostId, double Health)?> _blows = new();
    // Follower: blows that had killed one of the owner's units but the unit's own cheat-death passive put its health
    // back inside the damage - held up at one health for its dying throw (the blood golem's exploding countdown, a
    // doom thrall's, a chainbound's unbreakable, a KO'd NPC's), or wholly restored (the zombie's back from the dead).
    // Killing blows still: sent as one, so the owner's real unit is brought below one health and its own passive takes
    // over there - else it is left standing at one for good, while our copy dies of its dying throw and the roster makes
    // the unit anew, whole again. With the blow's own damage and whether it was a killing one: what the health shows
    // after the unit's own doing put it back is no measure of either.
    private readonly List<(Instance Target, long HostId, double Damage, bool Killed)> _absorbed = new();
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
        // (A knockback our player owns: what it does is ours.)
        Scripts.scr_knockback.Before(context, call =>
        {
            // (Kept first, as IsOursDeep: a script's self can be a handle that isn't an instance.)
            Begin(Handles.Kept(call.Self) is { IsNone: false, Exists: true } self
                && IsOurPlayer(Handles.Owner(self.Get("owner"))));
            return false;
        });
        Scripts.scr_knockback.After(context, _ => End());
        // (A unit's own step done: marked for the roster on the owner (AreaUnits.Stepped) - what carries a
        // follower's attack of opportunity for the move. A knockback takes no step - its displacement is
        // scr_change_coordinat - and is marked by nothing, so it provokes none there.)
        Scripts.scr_turn.After(context, call =>
        {
            if (call.Result.AsBool && Handles.Kept(call.Self) is { IsNone: false } unit)
                _areaUnits.Stepped(unit);
        });
        // (A thrown net landing - ours: the net it puts on its target is ours. The game makes the net the target's own
        // effect, so it's known by this.)
        context.OnCode("gml_Object_o_net_throw_Alarm_0",
            before: (net, _) =>
            {
                Begin(!net.IsNone && IsOursDeep(net));
                return false;
            },
            after: (_, _) => End());
        // (A thrown net item landing - the same, from the other way the game throws one: the net out of our bag, as
        // o_throwed_loot. It lands in the thrower's game alone - the others fly a copy of the item (LootSync), which
        // runs nothing - so ours is the one that must reach the owner.)
        context.OnCode("gml_Object_o_throwed_loot_Other_11",
            before: (shell, _) =>
            {
                Begin(OurNetThrow(shell));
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
                // (The swap moved both of its targets - whichever of them is another player's stand-in is taken
                // along for real: told where they now stand here.)
                if (exchange.Exists && exchange.Get("target_array").AsArray is { } targets)
                {
                    for (int i = 0; i < targets.Length && i < 2; i++)
                        SendStandInTeleport(targets[i]);
                }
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
                    // (The mark took its target - another player's stand-in: they're taken along for real, told
                    // where they now stand here.)
                    SendStandInTeleport(mark.Get("target"));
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
        // (A copy's death sequence - o_enemy's user event 6, from its Step at no health: the death voice, the
        // arrows dropped, the instance gone. A copy left dead of a true kill (Finished) skips it - the copy
        // stands till the owner's roster takes it, for its XP and the owner's word to be the one on the death -
        // but a crit death's own reward (blow_after_blow, which o_enemy's Destroy reads is_crit_death for) is
        // the copy's to take here: the flag is the copy's, set by the killing blow's own resolution - the blow's
        // crit outcome runs after the damage's account (scr_attack_result_crit_post_damage), and the copy's
        // death sequence runs after all of it, on the copy's next step.)
        context.OnCode("gml_Object_o_enemy_Other_16", before: (self, _) =>
        {
            if (!Following || !_inSharedWorld() || self.IsNone || !self.Exists
                || !self.Get("mp_true_kill").AsBool)
                return false;
            if (self.Get("is_crit_death").AsBool && !self.Get("mp_blow_after_blow").AsBool)
            {
                self["mp_blow_after_blow"] = true;
                Game.CallScript("scr_skill_call_passive", default, 6631, self.Get("last_attacker"));
            }
            return true;
        });
        // (A follower's own actions on the owner's units: where they put them, and the effects they put on them.)
        Scripts.scr_change_coordinat.After(context, CoordinatesChanged);
        Scripts.scr_effect_create.After(context, EffectCreated);
        // The effects the game itself ends with a hit - the ancient troll's regeneration, taken off by a melee strike
        // (o_b_troll_regeneration's user event 3, from scr_damage's walk of a unit's buffs). In a follower's game the
        // strike lands on its copy of the owner's troll: the debuff it leaves is forwarded like any effect
        // (EffectCreated), but the buff's own end - the locks it held, its end animation - never reaches the owner,
        // whose troll keeps regenerating while the copy reads interrupted. The owner is told, and takes its real one
        // off with the same Destroy event.
        context.OnCode("gml_Object_o_b_troll_regeneration_Other_13", before: (self, _) =>
        {
            if (Following && _inSharedWorld() && !self.IsNone
                && self.Get("attack_result").Kind == GmKind.String
                && Game.CallScript("scr_attack_result_is_melee", self).AsBool
                && Instance.Of(self.Get("target")) is { IsNone: false } target
                && _areaUnits.OwnerIdOf(target) is { } hostId)
                _session.Send(new UnitEffectRemovedPacket(hostId, "o_b_troll_regeneration"), _ownership.Owner);
            return false;
        });
        Scripts.scr_effect_update.Before(context, _ =>
        {
            _refreshing++;
            return false;
        });
        // Teamkill off: our own doing on another player's stand-in (their character's, or a summon's) is no harm at
        // all. The damage is never worked out - the calculation refused, so the callers deal what it returned: none,
        // and with none dealt they take no health off, show no number, no blood, no hit sound. (On the owner's game
        // an attack on a stand-in is stopped whole in AttackOnPlayer already; a follower's melee skill still lands
        // here, as does any game's skill or spell.) PvE - one of the place's units' doing - is not ours, and is
        // worked out as ever, its figure the one the player's own game takes.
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
            if (_damages.Count > 0 && _damages.Pop() is { } damage)
            {
                if (damage.Ours)
                    Finished((damage.Target, damage.HostId, damage.Health));
                else
                    Undone(damage);
            }
            KeepCopyStanding(call);
        });
        Scripts.scr_effect_update.After(context, call =>
        {
            _refreshing = Math.Max(0, _refreshing - 1);
            EffectRefreshed(call);
        });
        // Handle block during replayed attacks (ReceiveAttack/ReceiveSummonAttack): when the owner's unit attacks
        // us and we replay it locally (forced attack), our real character may block. The game's scr_attack_result_block
        // should deduct Block_Power, but with forced: true it might not. We record Block_Power before the replayed
        // attack and compare after block; if not deducted, we deduct it manually (standard block cost = 10).
        Scripts.scr_attack_result_block.After(context, call =>
        {
            if (!_inSharedWorld() || !Gm.InGame || _hostsAttack == 0 || call.Args.Length < 1)
                return;
            // (The block's target is its first argument - its Self is the attacker, as Combat.OnAttack reads it.)
            Instance target = Instance.Of(call.Args[0]);
            if (target.IsNone || !target.Exists)
                return;
            // Only care about our real character or our summons blocking during a replayed attack
            bool isPlayer = OurPlayer.Instance is { IsNone: false } p && target.Equals(p);
            bool isSummon = SummonSync.IsOurs(target);
            if (!isPlayer && !isSummon)
                return;
            int targetId = target.Get("id").AsInt;
            float currentPower = (float)target.Get("Block_Power").AsReal;
            // Check if we recorded Block_Power before this replayed attack
            if (_replayBlockPower.TryGetValue(targetId, out var stack) && stack.Count > 0)
            {
                float beforePower = stack.Peek();
                if (currentPower >= beforePower)
                {
                    // Game didn't deduct Block_Power (or it increased, which shouldn't happen). Deduct standard block cost.
                    const float BlockCost = 10f;
                    float newPower = Math.Max(0, beforePower - BlockCost);
                    target["Block_Power"] = newPower;
                    // (With its recovery, as the game spends it: Block_Power alone would be put back from the
                    // recovery at the next turn.)
                    float maxPower = (float)target.Get("Block_PowerMax").AsReal;
                    if (maxPower > 0)
                        target["Block_RecoveryStatus"] = newPower / maxPower;
                    // Update the stack top so subsequent blocks in the same attack use the new value as baseline
                    stack.Pop();
                    stack.Push(newPower);
                    _context.Log($"Replayed attack blocked by {(isPlayer ? "player" : $"summon {targetId}")}: Block_Power not deducted by game, manually set {beforePower} -> {newPower}");
                }
                else
                {
                    // Game deducted Block_Power correctly. Update stack top to current value for potential subsequent blocks.
                    stack.Pop();
                    stack.Push(currentPower);
                    _context.Log($"Replayed attack blocked by {(isPlayer ? "player" : $"summon {targetId}")}: Block_Power deducted {beforePower} -> {currentPower}");
                }
            }
            else
            {
                _context.Log($"Replayed attack blocked by {(isPlayer ? "player" : $"summon {targetId}")}, Block_Power {currentPower} (no pre-attack record)");
            }
        });
        // (A stand-in is an ordinary enemy on its cell so the game's projectile and area lookups find it. Put the old
        // Unbreakable flag back for just its click events - the game's own early exits, including Shift-click
        // inspection, then run as they always did - and let PlayerManager clear it on the next step. Teamkill on, a
        // player is a target like any enemy only in the game's attack-select mode (MayAttackPlayers): in it their
        // click events run, so a left-click attacks them - the melee blow or the ranged shot locked onto their cell -
        // and the right-click menu offers the game's own Attack (the game leaves Attack off Unbreakable targets
        // itself). Out of it, or teamkill off, they read as teamkill-off stand-ins: clicks and the Attack menu do
        // nothing - Shift-click inspect and KO inspect still open, both marked before the flag ever matters.)
        // (Save for one: a skill already armed with teamkill on. The mouse events run before the step that resolves
        // the click - the skill's own use event refuses an Unbreakable target (o_skill_Other_11), and the step that
        // runs the GUI's click handling is the camera's, made before the stand-in's, so PlayerManager's clear lands a
        // step too late for this click. With a skill armed the click designates that skill's target, not an attack -
        // o_enemy's Mouse_4 and Mouse_5 both exit on skill_activate - so the flag would only ever refuse the very
        // skill just aimed at the stand-in. Teamkill off it still goes on: there a stand-in is not to be targeted,
        // and the skill's designation is refused as it always was.)
        void Unclickable(string script) => context.OnCode(script, before: (self, _) =>
        {
            // A skill armed and teamkill on: this click is designating that skill's target, not swinging at them.
            bool designating = _allowTeamkill() && Game.Global["skill_activate"].AsBool;
            if (Gm.InGame && _inSharedWorld() && IsStandIn(self) && !MayAttackPlayers && !designating)
                self["Unbreakable"] = true;
            return false;
        });
        Unclickable("gml_Object_o_enemy_Mouse_4");
        Unclickable("gml_Object_o_enemy_Mouse_5");
        Unclickable($"gml_Object_{_players.ObjectName}_Mouse_5");
        // (The menu's Attack forces the attack-select flag true around its simulated click - so a menu opened while
        // the mode was held and its Attack clicked after it let go would pass the gate above. Decided here, before
        // the game forces anything: not attackable now, the button does nothing.)
        context.OnCode("gml_Object_o_context_button_Mouse_4", before: (button, _) =>
        {
            if (Gm.InGame && button.Get("func") is { Kind: GmKind.String } func && func.AsString == "Attack"
                && Instance.Of(button.Get("interact_id")) is { IsNone: false } target && target.Exists
                && IsStandIn(target) && !MayAttackPlayers)
                return true;
            return false;
        });
        session.On<UnitMovedPacket>(ReceiveMove);
        session.On<PlayerMovedPacket>(ReceivePlayerMove);
        session.On<UnitEffectPacket>(ReceiveEffect);
        session.On<UnitEffectRemovedPacket>(ReceiveEffectRemoved);
        session.On<UnitHitPacket>(ReceiveHit);
        session.On<EnemyAttackPacket>(ReceiveAttack);
        session.On<StandInHitPacket>(ReceivePlayerHit);
        session.On<PlayerEffectPacket>(ReceivePlayerEffect);
        session.On<PlayerTeleportedPacket>(ReceiveTeleport);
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
        _pendingAttacks.Clear();
        _replayBlockPower.Clear();
        _showingHealthChange = false;
    }

    // Whether we run the place we're in with others (our units are the real ones), or follow whoever does (ours are copies).
    private bool Owning => _ownership.Role == AreaRole.Owner;
    private bool Following => _ownership.Role == AreaRole.Follower;

    // Whether attacking another player is on offer right now: the gate lives on PlayerManager (MayAttackPlayers) -
    // the "Allow teamkill" setting on, and the game's attack-select mode held - where Draw's highlight and the
    // cursor's colour read the same, so nothing shows a player attackable that this wouldn't attack.
    private bool MayAttackPlayers => _players.MayAttackPlayers;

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
        if (AttackUnderWay(target))
            return null;
        bool ours = _ourActions > 0 || IsOursDeep(call.Self);
        return (target, hostId, target.Get("HP").AsReal, ours);
    }

    // Whether a tracked attack (Started's) on the unit is still under way: what the attack does to the unit while it
    // runs is the attack's own account to keep (Finished, when it is done), not a damage's of its own (DamageStarted's).
    private bool AttackUnderWay(Instance target)
        => _attacks.Any(a => a is { } attack && attack.Target.Equals(target));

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

    // Follower: one of the owner's units left with no health by a blow no packet carries. The tracked paths above
    // clamped or restored the ones that were ours to send, and the ones that weren't are undone; what's left is a blow
    // we couldn't attribute at all - dealt inside a replayed attack's window, a roster going in, a unit the owner's
    // roster no longer lists. Left to its own step, the copy would run the game's death sequence and go, while the
    // owner's real one stands: its own cheat-death passive having held it up there on its own roll (the zombie's back
    // from the dead), the two games' units part - dead here, alive there - and the copy's Destroy crashing on whatever
    // the game left half-made. Whether it lives or dies is the owner's to say, in the owner's game, and the roster
    // carries the saying back; so the copy stands at one health till it does.
    // (An attack's own blows are none of this - the attack is under way on the unit (AttackUnderWay, as
    // DamageStarted reads it), and its Finished keeps their account when the attack is done: it reads what the blow
    // left the unit - one of the copy's at no health is a killing blow, sent as one, the blow's damage and all - and
    // clamps the copy itself once the account is made. Clamped here first, the attack would read the unit at one
    // health instead: its damage a point or more short, its kill unreported - the owner's real unit left standing at
    // what a blow it never heard of took - and every blow after it reading no damage at all, the unit deadlocked at
    // that health in both games, none the weaker for the client's trying: a kill only a cheat-death passive's own
    // record (BlowFinished's) could report, the ordinary enemy's lost to it.)
    private void KeepCopyStanding(ScriptCall call)
    {
        if (!Following || !_inSharedWorld() || call.Args.Length < 1)
            return;
        Instance target = Instance.Of(call.Args[0]);
        if (target.IsNone || !target.Exists || _areaUnits.OwnerIdOf(target) is null)
            return;
        if (AttackUnderWay(target))
            return;
        // (A copy left dead of a true kill (Finished) stands at its death, not held at one health: the game's
        // own kill checks read it dead here, and the owner's roster takes it when it says so.)
        if (target.Get("mp_true_kill").AsBool)
            return;
        if (target.Get("HP").AsReal <= 0)
            target["HP"] = 1;
    }

    // Follower: a blow (scr_simple_damage) starting on one of the owner's units - an attack's own hit included, whose
    // account the attack's Finished keeps - with its health before.
    private (Instance, long, double)? BlowStarted(ScriptCall call)
    {
        if (!Following || !_inSharedWorld() || call.Args.Length < 1 || Ours(call.Args[0]) is not var (target, hostId))
            return null;
        return (target, hostId, target.Get("HP").AsReal);
    }

    // Follower: the blow done. One that left the unit above what the blow alone would have - the game clamps the health
    // back inside the damage (scr_simple_damage takes it off to no less than none, then broadcasts the passives, and a
    // cheat-death one sets it back: o_enemy_pass_flesh_explosion and its kin to one for the unit's dying throw, the
    // zombie's back from the dead to all of it) - is a blow landed still: its damage goes, and a killing one is sent as
    // one, so the owner's real unit is brought below one health and its own passive takes over there.
    private void BlowFinished((Instance Target, long HostId, double Health) blow, GmValue dealt)
    {
        if (!blow.Target.Exists || dealt.Kind != GmKind.Real)
            return;
        double health = blow.Target.Get("HP").AsReal;
        // (The health the blow alone would have left, before any passive's doing: what the blow took off, clamped to
        // none. Above it, the unit's own doing put health back.)
        double wouldBe = Math.Max(0, blow.Health - dealt.AsReal);
        if (blow.Health > 0 && health > wouldBe)
            _absorbed.Add((blow.Target, blow.HostId, dealt.AsReal, blow.Health - dealt.AsReal <= 0));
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

    // Whether a thrown item landing is one of our nets: our throw's shell, carrying the net item. The landing runs in
    // the thrower's game alone - the others' copies just fly - so this is where a net out of our bag is known for ours.
    private static bool OurNetThrow(Instance shell)
        => !shell.IsNone && shell.Exists && IsOursDeep(shell)
            && Instance.Of(shell.Get("loot_object")) is { IsNone: false, Exists: true } loot
            && loot.Get("object_index").AsInt == (int)GameObjectId.o_loot_net;

    // A status effect on another player's stand-in, as a packet to them (their game puts it on their real
    // character - or their summon). The effect by its object's name, the duration it got, its stage, as the unit
    // effects go (UnitEffectPacket), and whose hand dealt it (fromUnit): the place's own, or ours - the packet's
    // FromUnit. Teamkill gating is the callers': they know whose hand dealt it.
    private void SendPlayerEffect(GmValue effect, GmValue duration, GmValue stage, int slot, Instance standIn,
        bool refresh, bool fromUnit)
    {
        string name = Gm.ObjectGetName(effect.AsInt);
        // (The dungeon's and night's darkness is no unit's doing: scr_unit_light_update is its only maker, and every
        // game makes its own for its own units there. A copy put on a player's real character would sit there already
        // made when their game's own light update runs - which then skips its making, and the making is what recomputes
        // the sight around a player new to a room (o_fogrender's user event 2): their dark vision would stay nothing
        // till their first step. Left to every game's own light.)
        if (name == "o_db_dark")
            return;
        // (Pathfinder's mark - o_db_trailblazer, what the survival passive tags a tracked enemy with - is no player's
        // to carry. The game's own hearing and Pathfinder code (scr_hearing_indicator_create) puts it on anything
        // is_player does not know, and a player's stand-in is an o_enemy child that is_player does not know: out of
        // our vision and within VSN a stand-in takes the mark off like any enemy. Sent on, it is permanent and
        // undeduped on the real character - it stacks for every meeting the two have, and the evasion it eats takes
        // EVS down to its floor. The stand-in keeps it (the game's own doing, and a stand-in's stats are the owner's
        // game's alone); it is not sent.)
        if (name == "o_db_trailblazer")
            return;
        double length = duration.AsReal;
        double stacks = stage.IsUndefined ? 1 : stage.AsReal;
        GmValue summon = standIn.Get("mp_summon");
        long summonId = summon.IsUndefined ? -1 : (long)summon.AsReal;
        _session.Send(new PlayerEffectPacket(name, (float)length, (float)stacks, refresh, fromUnit, summonId), slot);
        _context.Log($"Put {name} ({length}) on {_session.Players.First(p => p.Slot == slot).Name}"
            + $"{(summonId >= 0 ? $" (summon {summonId})" : "")}{(fromUnit ? " (the place's doing)" : "")}");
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
        _session.Send(new StandInHitPacket(hit.UnitId, (float)damage, hit.SummonId), hit.Slot);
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
    // owner, or its owner's owner). (Kept before anything is read off it, as Theirs does: what a script lends as its
    // self can be a struct's or the game's noone's handle - not an instance - and IsNone and Exists both pass such a
    // handle while the callback that lent it runs, so the engine's variable accessor, asked through one, reads what
    // isn't there and takes the game down. Kept, such a handle is none, and none is never ours.)
    internal static bool IsOursDeep(Instance thing)
    {
        for (int depth = 0; depth < 3 && !thing.IsNone && thing.Exists; depth++)
        {
            Instance kept = Handles.Kept(thing);
            if (kept.IsNone || !kept.Exists)
                return false;
            if (IsOurPlayer(kept))
                return true;
            GmValue owner = kept.Get("owner");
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

    // Follower: the attack done - what it took off the unit goes to the owner. A killing blow the unit's own passive
    // held up or restored - it stands at one health, its dying throw begun, or whole again on its back from the dead -
    // is a killing blow still: the owner deals it in full, and the real unit's own passive takes over there. A blow
    // that left the copy at no health, it standing above none before and none of the unit's own doing putting it
    // back, is a true kill: the copy is left dead of it (marked, its death sequence skipped, the owner's roster
    // taking it) and the kill's triggers run here. The blow's damage is the blow's (BlowFinished kept it): what the
    // health shows after the unit's own doing put it back is no measure of it.
    private void Finished((Instance Target, long HostId, double Health) attack)
    {
        if (!attack.Target.Exists)
            return;
        double health = attack.Target.Get("HP").AsReal, damage = attack.Health - health;
        bool killed = health <= 0, held = false;
        for (int i = _absorbed.Count - 1; i >= 0; i--)
        {
            if (!_absorbed[i].Target.Equals(attack.Target))
                continue;
            (Instance Target, long HostId, double Damage, bool Killed) absorbed = _absorbed[i];
            _absorbed.RemoveAt(i);
            held = true;
            damage = Math.Max(damage, absorbed.Damage);
            killed |= absorbed.Killed;
        }
        if (damage <= 0 && !killed)
            return;
        // (A true kill - the blow left the copy at no health, it stood above none before, and no cheat-death's hand
        // is in it (BlowFinished's _absorbed, gone through above). The copy is left dead, not held at one health:
        // the game's own kill checks read the target's health where the blow lands - a skill's reward on the unit it
        // found dead, o_headshot's and its kin - and a copy held at one reads alive to all of them, the kill's
        // rewards lost with the blow that landed it. Marked, it stands dead till the owner's roster takes it
        // (KeepCopyStanding, its death sequence), and the kill's own triggers run here - the owner's game skips them
        // on a follower's kill, its last_attacker being the follower's stand-in, no player to it.)
        bool trueKill = health <= 0 && attack.Health > 0;
        if (trueKill)
            attack.Target["mp_true_kill"] = true;
        _session.Send(new UnitHitPacket(attack.HostId, (float)damage, killed), _ownership.Owner);
        if (trueKill)
            KillTriggers(attack.Target);
        _context.Log($"Hit the host's unit {attack.HostId}: {damage} damage"
            + (trueKill ? ", left dead here, its kill's triggers run"
            : killed ? (held ? ", its own dying throw begun" : ", leaving it none") : ""));
    }

    // Follower: a copy of the owner's left dead by a true kill (Finished) - the player-kill part of o_enemy's Destroy,
    // run here on the follower's side. The owner's game skips it on a follower's kill (its last_attacker is the
    // follower's stand-in, no player to it), and the copy's own death never runs here (its death sequence skipped,
    // the copy standing for the owner's word and its XP). What the dying unit's own passives do on its death - its
    // aura of demise, its last words - and the kill speeches are the owner's to run on the real unit's death, not
    // doubled here.
    private void KillTriggers(Instance unit)
    {
        // (The killer's kill-trigger passives - triumph, gloat and its kin, their user event 9 with the killed unit
        // as their target, as o_enemy's Destroy sets it.)
        foreach (Instance passive in Instances.All(GameObjectId.o_skill_passive))
        {
            if (!Units.IsPlayer(passive.Get("owner")))
                continue;
            passive["target"] = unit;
            Game.CallBuiltinAs("event_user", passive, unit, 9);
        }
        // (The states a player's kill answers to - heroism, catharsis, deathwish - with the killed unit as the
        // attacker's target, set and taken back as o_enemy's Destroy does.)
        foreach (Instance state in Instances.All(Gm.AssetGetIndex("c_abstract_states")))
        {
            if (!Units.IsPlayer(state.Get("target")))
                continue;
            state["attacker_target"] = unit;
            Game.CallBuiltinAs("event_user", state, unit, 9);
            state["attacker_target"] = -4;
        }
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
        // (What stands of the unit after a killing blow is the game's own here: a cheat-death passive's doing - held
        // at one health for its dying throw, or wholly restored, the zombie's back from the dead - takes over as it
        // would for any death of the unit's own. Nothing is forced onto it: their copy never dies of a blow either
        // (KeepCopyStanding), so there is no copy left dead here for a living unit there to answer - whether it lives
        // or dies is the owner's to say, in the owner's game, and the roster carries the saying back, the copy's
        // health and frame with it.)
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
        // (Our own player's - or our summon's - attack on a stand-in isn't an enemy's to send to their game: it resolves
        // here, as friendly fire - FriendlyFire's Combat.OnAttack sends its damage to the stand-in's player.)
        if (IsOursDeep(call.Self))
            return false;
        Instance target = Instance.Of(call.Args[0]);
        if (target.IsNone || !target.Exists || target.Get("object_index").AsInt != _players.ObjectIndex)
            return false;
        Instance attacker = call.Self;
        // (Our own hand - our player's or our summon's blow at them, teamkill on: ours to roll, as the game rolls it
        // against any enemy. What it deals goes to their game from the game's own paths below - the hit through
        // scr_simple_damage, the effects it puts on them through scr_effect_create - so stopping the attack here
        // would leave a melee blow, or a shot locked onto their cell, nothing at all. Another hand's attack - one
        // of the place's units' - stays the PvE replay it is, teamkill or no.)
        if (_allowTeamkill() && IsOursDeep(attacker))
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
        // (The ancient troll strikes beside it only. The owner's game may have struck at where it still had our
        // stand-in - we'd stepped away, and our new cell hadn't reached it - and a replayed attack checks no distance:
        // a sure hit for moving away, like an attack of opportunity the troll doesn't have.)
        if (OutOfTrollReach(unit, player))
        {
            _context.Log($"The ancient troll's attack dropped: we're at {Units.CellOf(player)}, out of its reach (it's at {Units.CellOf(unit)})");
            return;
        }
        // Record Block_Power before the replayed attack, so we can detect if block deducted it correctly.
        RecordReplayBlockPower(player);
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
        finally
        {
            _hostsAttack--;
            ClearReplayBlockPower(player);
        }
    }

    // Whether a unit is the ancient troll with our player next to none of its body's cells (placelist, around its own).
    private static bool OutOfTrollReach(Instance unit, Instance player)
    {
        if (unit.Get("object_index").AsInt != (int)GameObjectId.o_ancientTroll
            || unit.Get("placelist").AsArray is not { } placelist)
            return false;
        Cell at = Units.CellOf(unit), ours = Units.CellOf(player);
        for (int i = 0; i + 1 < placelist.Length; i += 2)
            if (at.Offset(placelist[i].AsInt, placelist[i + 1].AsInt).DistanceTo(ours) <= 1)
                return false;
        return true;
    }

    // Caster: one of the owner's units attacks our summon - our copy of it attacks the real summon, as it attacks us.
    private void ReceiveSummonAttack(RemotePlayer from, SummonAttackedPacket attack)
    {
        if (!Following || from.Slot != _ownership.Owner || !_inSharedWorld() || !Gm.InGame)
            return;
        Instance unit = _areaUnits.LocalOf(attack.UnitId), summon = Instance.FromId((int)attack.SummonId);
        if (unit.IsNone || !summon.Exists || !SummonSync.IsOurs(summon))
            return;
        // Record Block_Power before the replayed attack.
        RecordReplayBlockPower(summon);
        _hostsAttack++;
        try
        {
            // (Its sounds forwarded as the attack on us is: the owner's game skipped its own.)
            using (_frameLog.SuppressCapture())
            using (_sounds.ForwardReplay())
                _frameLog.ReplayWithoutLog(() => StoneForge.Combat.Attack(unit, summon, forced: true));
        }
        finally
        {
            _hostsAttack--;
            ClearReplayBlockPower(summon);
        }
    }

    // One of the others hit us (or our summon) with a projectile, a spell or a thrown item - no attack was made, so
    // there's nothing to replay: they send the damage their game worked out, and our real character takes it, as the
    // stand-in would have if it had our health and armour. Two kinds of hand: one of the place's units (a roster id -
    // the owner's game, PvE, always taken), or another player's own doing (UnitId of -1: their character, or something
    // of theirs - harm, taken only when our teamkill setting permits it). Not sent back: we're not a unit of theirs.
    private void ReceivePlayerHit(RemotePlayer from, StandInHitPacket hit)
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

    // A spell or skill put a status effect on our stand-in: our real character takes it - a new one, or a refresh -
    // as the owner's units' effects do (ReceiveEffect). From one of the place's units, or anything of the place's
    // (the packet's FromUnit, PvE): always taken, as the stand-in's hits are. From one of us (our own doing): sent
    // only by a player whose teamkill setting is on; refused when ours is off - a status effect is harm, and harm
    // is what teamkill permits.
    private void ReceivePlayerEffect(RemotePlayer from, PlayerEffectPacket effect)
    {
        if (!_inSharedWorld() || !Gm.InGame || (!effect.FromUnit && !_allowTeamkill()))
            return;
        // (Pathfinder's mark - o_db_trailblazer - is no player's to carry, and none is made to send (SendPlayerEffect
        // keeps it off). A game that has not learnt that yet still sends it, off a stand-in it has tracked as an
        // enemy; it is not taken here either, so a player is no worse for the sending game's version.)
        if (effect.Effect == "o_db_trailblazer")
            return;
        Instance target = effect.SummonId >= 0 ? Instance.FromId((int)effect.SummonId) : OurPlayer.Instance;
        if (target.IsNone || !target.Exists || (effect.SummonId >= 0 && !SummonSync.IsOurs(target)))
            return;
        // (The duration is the sender's game's word - the "Status length" rule's work done where it was made:
        // held, so ours doesn't stretch it again.)
        using (StatusLength.Hold())
        {
            if (effect.Refresh)
                RefreshEffect(effect.Effect, target, effect.Duration, (int)effect.Stage);
            else
                UnitEffects.Create(effect.Effect, target, effect.Duration, _players.UnitOf(from.Slot), effect.Stage);
        }
        _context.Log($"{from.Name} put {effect.Effect} ({effect.Duration}) on us"
            + $"{(effect.SummonId >= 0 ? $" (summon {effect.SummonId})" : "")}{(effect.Refresh ? " (a refresh)" : "")}");
    }

    // ---- a movement spell taking another player along ----

    // Caster: our spell (Wormhole's mark, Planar Exchange) has just moved one of the targets, and it's another
    // player's stand-in: tell them where they now stand in our game. Sent whatever the teamkill setting is -
    // these spells trade places, they don't harm. Their game puts their real character there, and their own
    // state sync carries the move to everyone else.
    private void SendStandInTeleport(GmValue unit)
    {
        if (!_inSharedWorld() || !Gm.InGame || StandInSlotOf(unit) is not { } slot)
            return;
        // (A summon's stand-in: the spell moved the summon, not its caster's character - the caster's game runs
        // their summons and puts it where it will; only a player's own character is told where it now stands.)
        if (!Instance.Of(unit).Get("mp_summon").IsUndefined)
            return;
        Cell cell = Units.CellOf(Instance.Of(unit));
        _session.Send(new PlayerTeleportedPacket(OurPlayer.Place ?? "", (short)cell.X, (short)cell.Y), slot);
        _context.Log($"{_session.Players.First(p => p.Slot == slot).Name} was taken by our magic to {cell}");
    }

    // Their side of it: onto the cell their stand-in was moved to here. The same move the game's own teleports
    // make (scr_change_coordinat: the grids, the tile's effects), our character's walk left to finish - a swap
    // yanks a walking character, but a player's walk is their own: ours going on, the teleport missed, and said so.
    private void ReceiveTeleport(RemotePlayer from, PlayerTeleportedPacket packet)
    {
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || Rooms.IsChanging)
            return;
        Instance me = OurPlayer.Instance;
        if (me.IsNone || OurPlayer.Place is not { } place || packet.Place != place)
            return;
        Cell mine = Units.CellOf(me), theirs = new(packet.CellX, packet.CellY);
        if (theirs == mine)
            return;
        if (!IdleHere(me))
        {
            _context.Log($"{from.Name}'s magic tried to take us to {theirs} - we were busy, and stayed put");
            return;
        }
        if (!Units.CanTake(me, theirs))
        {
            _context.Log($"{from.Name}'s magic tried to take us to {theirs}, which isn't free here");
            return;
        }
        Game.CallScript("scr_change_coordinat", me, theirs.Center.X, theirs.Center.Y);
        _context.Log($"{from.Name}'s magic took us to {theirs}");
    }

    // Standing still: no path, not moving, on its cell, free to move (Follow's, for our own player here).
    private static bool IdleHere(Instance me)
        => me.Get("path").AsReal <= 0.5 && !me.Get("is_moving").AsBool && !me.Get("lock_movement").AsBool
            && me.Get("xx").AsReal == me.Get("x").AsReal && me.Get("yy").AsReal == me.Get("y").AsReal;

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
        // (On another player's stand-in - our spell's stun on them: theirs to have, when teamkill is on. Their game
        // puts it on their real character, whose own state sync shows it to everyone.)
        if ((_ourActions > 0 || ourOwn) && _allowTeamkill() && StandInSlotOf(call.Args[2]) is { } targetSlot)
        {
            SendPlayerEffect(call.Args[0], call.Args[1], call.Args.Length > 4 ? call.Args[4] : default, targetSlot,
                Instance.Of(call.Args[2]), refresh: false, fromUnit: false);
            NoNetDrop(call);
            return;
        }
        // (On another player's stand-in from a hand not ours - the place's: a thrower's web, a caster's debuff.
        // Theirs to have whatever the teamkill setting is, as the stand-in's hits are. Only the owner's game sends:
        // a follower's copy of a unit doing it is that blow twice, the real one's stand-in taking it from the
        // owner's game.)
        if (Owning && _ourActions == 0 && !ourOwn && StandInSlotOf(call.Args[2]) is { } hitSlot)
        {
            SendPlayerEffect(call.Args[0], call.Args[1], call.Args.Length > 4 ? call.Args[4] : default, hitSlot,
                Instance.Of(call.Args[2]), refresh: false, fromUnit: true);
            NoNetDrop(call);
            return;
        }
        if ((_ourActions == 0 && !ourOwn) || Ours(call.Args[2]) is not var (copy, hostId))
            return;
        string name = Gm.ObjectGetName(call.Args[0].AsInt);
        double stage = call.Args.Length > 4 && !call.Args[4].IsUndefined ? call.Args[4].AsReal : 1;
        SendEffect(copy, hostId, name, call.Args[1].AsReal, stage, refresh: false);
        NoNetDrop(call);
    }

    // A net put on a stand-in or a copy isn't the real one: its end drops no net item. The game that has the real
    // target drops it, and its loot reaches the rest of us (LootSync) - a drop here would be a second net.
    private static void NoNetDrop(ScriptCall call)
    {
        if (call.Args.Length > 0 && Gm.ObjectGetName(call.Args[0].AsInt) == "o_db_net"
            && Instance.Of(call.Result) is { IsNone: false, Exists: true } net)
            net["netDropOnDestroy"] = false;
    }

    // Follower: scr_effect_update(effect, target, duration, stacks) refreshed an effect on one of the owner's units (or
    // made it): the owner does the same to the real one.
    private void EffectRefreshed(ScriptCall call)
    {
        // (A refresh of ours on another player's stand-in: theirs to have, when teamkill is on.)
        if ((_ourActions > 0 || IsOursDeep(call.Self)) && _allowTeamkill() && call.Args.Length >= 3
            && StandInSlotOf(call.Args[1]) is { } targetSlot)
        {
            SendPlayerEffect(call.Args[0], call.Args[2], call.Args.Length > 3 ? call.Args[3] : default, targetSlot,
                Instance.Of(call.Args[1]), refresh: true, fromUnit: false);
            return;
        }
        // (A refresh from a hand not ours - the place's: theirs to have whatever the setting is, the owner's game's
        // word only, as the making is.)
        if (Owning && _ourActions == 0 && !IsOursDeep(call.Self) && call.Args.Length >= 3
            && StandInSlotOf(call.Args[1]) is { } hitSlot)
        {
            SendPlayerEffect(call.Args[0], call.Args[2], call.Args.Length > 3 ? call.Args[3] : default, hitSlot,
                Instance.Of(call.Args[1]), refresh: true, fromUnit: true);
            return;
        }
        if ((_ourActions == 0 && !IsOursDeep(call.Self)) || call.Args.Length < 3 || Ours(call.Args[1]) is not var (copy, hostId))
            return;
        string name = Gm.ObjectGetName(call.Args[0].AsInt);
        double stacks = call.Args.Length > 3 && !call.Args[3].IsUndefined ? call.Args[3].AsReal : 1;
        SendEffect(copy, hostId, name, call.Args[2].AsReal, stacks, refresh: true);
    }

    // Refresh an effect on a unit as scr_effect_update does, in managed code: the turns set on what's on, and one
    // made when it has fewer than stacks of it. (The game's own body sets the turns by walking every instance of
    // the effect's object - with (arg0), through the room's instance lists, where a stale entry left by an earlier
    // removal sends it into freed memory. One such walk faulted on a refresh arriving from another game: the
    // bridge caught the fault, and the hooked body's block - its call into C# answered with no result - fell
    // through and ran the body again over the fault; the game died rounds later inside malloc on the heap those
    // runs left. Ours walks only the target's own buffs list, through the engine's list built-ins, and writes the
    // turns by id - the paths the rest of the state sync already trusts.)
    private void RefreshEffect(string effect, Instance unit, double turns, int stacks)
    {
        int obj = Gm.AssetGetIndex(effect);
        if (obj < 0 || unit.IsNone || !unit.Exists)
            return;
        // (A making inside the refresh is sent as the refresh, not again as made - the hold the game's own call
        // carries through scr_effect_update's before and after hooks, kept here for the making below.)
        _refreshing++;
        try
        {
            GmValue buffs = unit.Get("buffs");
            bool listed = buffs.Kind == GmKind.Real && Game.CallBuiltin("ds_exists", buffs, 2).AsBool;
            // (The turn the game's refresh adds when the unit's buffs don't carry the change themselves - the one
            // scr_effect_create adds for a fresh making.)
            double duration = Math.Round(turns + (unit.Get("buffs_is_change").AsBool ? 0 : 1), MidpointRounding.AwayFromZero);
            int count = 0;
            if (listed)
                for (int i = 0, size = Game.CallBuiltin("ds_list_size", buffs).AsInt; i < size; i++)
                {
                    Instance on = Instance.Of(Game.CallBuiltin("ds_list_find_value", buffs, i));
                    if (on.IsNone || !on.Exists)
                        continue;
                    int onObj = on.Get("object_index").AsInt;
                    if (onObj != obj && !Gm.ObjectIsAncestor(onObj, obj))
                        continue;
                    count++;
                    // (The turns go on every instance of the effect's own object on the unit that points at it -
                    // the game's walk sets them on all of the object's instances; the list's are the unit's own.)
                    if (onObj == obj && Instance.Of(on.Get("target")).Equals(unit))
                        on.Set("duration", duration);
                }
            // (Fewer than the stacks asked for: one made, as the game's refresh makes it - the target its own
            // owner, the first stage, the turns as passed.)
            if (count < stacks)
                UnitEffects.Create(effect, unit, turns, unit);
        }
        finally
        {
            _refreshing = Math.Max(0, _refreshing - 1);
        }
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
        Units.Move(unit, move.Cell);
        // scr_change_coordinat marks a forced move, but Units.Move deliberately
        // only updates the grids. Interrupt work/sleep/custom animation here as
        // the knockback did on the acting client, without replaying its damage.
        unit["force_stop"] = true;
        unit["is_moving"] = true;
        Game.CallScript("scr_enemy_stop_animation", unit);
        _context.Log($"{from.Name} moved unit {move.UnitId} to {move.Cell}");
    }

    // Player: a movement spell swapped our stand-in in another player's game - our real character is moved to the cell our
    // stand-in went to (a teleport, as the swap is).
    private void ReceivePlayerMove(RemotePlayer from, PlayerMovedPacket move)
    {
        if (!_inSharedWorld() || !Gm.InGame)
            return;
        Instance player = OurPlayer.Instance;
        if (player.IsNone || !player.Exists)
            return;
        Cell cell = move.Cell;
        // (scr_change_coordinat, as ReceiveTeleport's and the game's swap make the move: out of the old
        // cell and into the new one in both grids. The game's scr_invisible_teleport touches neither grid
        // - the cell we left kept naming us in the position grid, a ghost cell nobody could stand on or
        // shoot through, and the cell we landed on read free to every unit here.)
        Game.CallScript("scr_change_coordinat", player, cell.Center.X, cell.Center.Y);
        _context.Log($"{from.Name} swapped us to {cell}");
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
                RefreshEffect(effect.Effect, unit, effect.Duration, (int)effect.Stage);
            else
                UnitEffects.Create(effect.Effect, unit, effect.Duration, _players.UnitOf(from.Slot), effect.Stage);
            // (A refresh made here is no longer the game's own call, so the telling of a refresh on a stand-in to
            // its owner - EffectRefreshed's place's hand, which the engine's calls still carry - doesn't see this
            // one: the owner's game hears it from us instead, and puts it on their real character.)
            if (effect.Refresh && StandInSlotOf(unit) is { } slot && Gm.AssetGetIndex(effect.Effect) is >= 0 and int refreshed)
                SendPlayerEffect(refreshed, effect.Duration, effect.Stage, slot, unit, refresh: true, fromUnit: true);
        }
        // (A player's effect on it: their part in its death, should it die of it.)
        if (!_hitBy.TryGetValue(effect.UnitId, out var hitters))
            _hitBy[effect.UnitId] = hitters = new();
        hitters.Add(from.Slot);
        _context.Log($"{from.Name} put {effect.Effect} ({effect.Duration}) on unit {effect.UnitId}{(effect.Refresh ? " (a refresh)" : "")}");
    }

    // Owner: a follower's hit ended an effect on one of our units (the ancient troll's regeneration, by a melee
    // strike): the real one comes off too, its own Destroy event run - its locks released, its end animation.
    private void ReceiveEffectRemoved(RemotePlayer from, UnitEffectRemovedPacket removed)
    {
        if (!Owning || !Gm.InGame)
            return;
        Instance unit = _areaUnits.UnitOf(removed.UnitId);
        if (unit.IsNone)
            return;
        foreach (var effect in UnitEffects.On(unit))
            if (effect.Name == removed.Effect && effect.Instance.Exists)
            {
                effect.Instance.Destroy();
                _context.Log($"{from.Name} ended {removed.Effect} on unit {removed.UnitId}");
                return;
            }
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

    // Record Block_Power of player or summon before a replayed attack, so we can verify/correct deduction on block.
    private void RecordReplayBlockPower(Instance target)
    {
        if (target.IsNone || !target.Exists)
            return;
        int id = target.Get("id").AsInt;
        float power = (float)target.Get("Block_Power").AsReal;
        if (!_replayBlockPower.TryGetValue(id, out var stack))
        {
            stack = new Stack<float>();
            _replayBlockPower[id] = stack;
        }
        stack.Push(power);
        _context.Log($"Recorded Block_Power {power} for {(target.Equals(OurPlayer.Instance) ? "player" : $"summon {id}")} before replayed attack (depth {_hostsAttack + 1})");
    }

    // Clean up recorded Block_Power after a replayed attack ends (pop the stack).
    // Called when _hostsAttack decrements to 0 or when nested attack ends.
    private void ClearReplayBlockPower(Instance target)
    {
        if (target.IsNone || !target.Exists)
            return;
        int id = target.Get("id").AsInt;
        if (_replayBlockPower.TryGetValue(id, out var stack) && stack.Count > 0)
        {
            stack.Pop();
            if (stack.Count == 0)
                _replayBlockPower.Remove(id);
        }
    }
}