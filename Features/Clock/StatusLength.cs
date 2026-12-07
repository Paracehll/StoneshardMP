using System;
using StoneForge;

// The scripts the rule rides: every long-lasting status is made, refreshed or extended through one of these - the
// making (scr_effect_create, which scr_modifier_change makes its new modifiers with too), the refresh
// (scr_effect_update), the extension (scr_modifier_change's adding of turns to one already on). Each carries the
// turns it's to last as a plain number, which is the one the rule multiplies.
// (scr_effect_create and scr_effect_update are declared already - CombatSync hooks them; a script is declared once
// per assembly.)
[assembly: HookScript(nameof(Scripts.scr_modifier_change))]

namespace StoneshardMP.Features.Clock;

// How many turns the long-lasting statuses take, over their own: the host's "Status length" rule (ServerSettings).
// The game's statuses are made with a number of turns each - a road altar's blessing 1440, the sleep's vigor 80 to
// 1500, a drug's or a training's or a medicine's its own - and this multiplies that as each is made, refreshed or
// extended: at 2, every blessing, meal, drug, training and artifact's effect on anyone lasts twice as many turns.
// A change of the rule in play stretches or shrinks the ones already on by the same share (1 to 2 doubles what's
// left of every one of them), so a status made under the old rule comes out as if it had been made under the new.
// Only the long ones: a status of under 60 turns - the fight's stances, stuns, bleeds and poisons - is as the game
// has it, and anything that damages by the turn is too (its ticks aren't for stretching), whatever its length.
// A save's effects come back with the turns they were saved with - the rule's word already in them (is_load).
public sealed class StatusLength
{
    // From here up, a status counts as long-lasting: the sleep's vigor at its shortest (80) is the least of the
    // family; the fight's own - stances, stuns, bleeds, poisons - lives under it.
    private const int LongDuration = 60;

    private readonly Func<double> _statusLength;
    // The rule as it was last applied: a change rescales by the share between the two.
    private double _applied;
    // The game's one object every effect descends from (c_buff), for sweeping them all on a change.
    private int _buffs = -2;
    // The effects that damage by the turn, by their object (a bleed of any limb, a burn, a poison, acid).
    private static int _bleed = -2, _fire = -2, _poison = -2, _acid = -2;
    // (While held, the hooks stand down: the durations the mod puts on from the others' games are those games'
    // word already, the rule's work done where they were made. Held only across a call.)
    private static int _held;

    public StatusLength(ModContext context, Func<double> statusLength)
    {
        _statusLength = statusLength;
        _applied = Current();
        Scripts.scr_effect_create.Before(context, Stretch);
        Scripts.scr_effect_update.Before(context, StretchRefresh);
        Scripts.scr_modifier_change.Before(context, StretchModifier);
    }

    /// <summary>Holds the rule off while it's held: the durations the mod puts on inside the hold are the world's
    /// word already (another game's, the rule's work done where they were made) - not to stretch again.</summary>
    public static IDisposable Hold() => new HoldScope();

    // The rule now, as the host has it (1, the game's own, at the least).
    private double Current() => Math.Max(1.0, _statusLength());

    // The turns of an effect being made (scr_effect_create(effect, duration, ...)), stretched by the rule.
    private bool Stretch(ScriptCall call)
    {
        if (_held > 0 || call.Args.Length < 2 || Current() == 1)
            return false;
        double duration = call.Args[1].Kind == GmKind.Real ? call.Args[1].AsReal : -1;
        // (A load's effects carry the turns they were saved with - the rule's word already in them.)
        if (duration < LongDuration || DamagesByTurns(call.Args[0].AsInt)
            || (call.Args.Length > 7 && call.Args[7].Kind == GmKind.Real && call.Args[7].AsReal != 0))
            return false;
        // (A remake of what's on - the game's buff trigger and buff change remake an effect with its own current
        // duration as a room or a location loads - isn't a fresh application either: stretching it again was the
        // doubling every enter and exit of a map gave a client's statuses.)
        if (RemakeOfWhatIsOn(call, 2, 0, duration))
            return false;
        call.Args[1] = duration * Current();
        return false;
    }

    // Whether the call remakes an effect that's already on its target with the very turns passed: the game's
    // preservation of what's on (o_buff_trigger's alarm, scr_buff_change, a modifier re-applied as saved), not a
    // new application of a base the rule is for.
    private static bool RemakeOfWhatIsOn(ScriptCall call, int targetArg, int objArg, double duration)
    {
        if (call.Args.Length <= targetArg || Instance.Of(call.Args[targetArg]) is not { IsNone: false, Exists: true } target)
            return false;
        int obj = call.Args[objArg].Kind == GmKind.Real ? call.Args[objArg].AsInt : -1;
        return UnitEffects.On(target).Exists(effect => effect.Object == obj && Math.Abs(effect.Duration - duration) < 0.5);
    }

    // The turns an effect is refreshed to (scr_effect_update(effect, target, duration, ...)), stretched by the rule.
    private bool StretchRefresh(ScriptCall call)
    {
        if (_held > 0 || call.Args.Length < 3 || Current() == 1)
            return false;
        double duration = call.Args[2].Kind == GmKind.Real ? call.Args[2].AsReal : -1;
        if (duration < LongDuration || DamagesByTurns(call.Args[0].AsInt))
            return false;
        call.Args[2] = duration * Current();
        return false;
    }

    // The turns a modifier is extended by and capped at (scr_modifier_change(target, modifier, add, max)), stretched
    // by the rule - the cap too, or it would clip what the rule has already stretched. A decrement (the vigor's turns
    // ticked down) is the game's own accounting, never an extension - stretched, the rule doubled what was left on
    // every tick of it - and a re-making of what's on with the turns it already has (a map crossed, the modifier
    // re-applied as saved) is the rule's word already. Only a fresh extension stretches.
    private bool StretchModifier(ScriptCall call)
    {
        if (_held > 0 || call.Args.Length < 4 || Current() == 1)
            return false;
        double add = call.Args[2].Kind == GmKind.Real ? call.Args[2].AsReal : -1;
        if (add <= 0 || RemakeOfWhatIsOn(call, 0, 1, add))
            return false;
        double max = call.Args[3].Kind == GmKind.Real ? call.Args[3].AsReal : -1;
        if (Math.Max(add, max) < LongDuration || DamagesByTurns(call.Args[1].AsInt))
            return false;
        call.Args[2] = add * Current();
        call.Args[3] = max * Current();
        return false;
    }

    // A change of the rule in play: the long, turn-less statuses on stretch or shrink by the share between the two
    // (they're swept off every unit there is - culled ones too, off screen as they are). Out of the game, there's
    // nothing on: the next ones made carry the new rule at their making.
    public void Tick()
    {
        double now = Current();
        if (now == _applied || _held > 0)
            return;
        if (!Gm.InGame)
        {
            _applied = now;
            return;
        }
        if (_buffs < 0)
            _buffs = Gm.AssetGetIndex("c_buff");
        if (_buffs < 0)
            return;
        double ratio = now / _applied;
        foreach (Instance effect in Instances.All(_buffs, true))
        {
            if (!effect.Exists)
                continue;
            GmValue duration = effect.Get("duration");
            if (duration.Kind != GmKind.Real || duration.AsReal < LongDuration
                || DamagesByTurns(effect.Get("object_index").AsInt))
                continue;
            effect["duration"] = Math.Round(duration.AsReal * ratio);
        }
        _applied = now;
    }

    // Whether an effect damages by the turn - the ones whose ticks a stretch would spread out: a bleed (any limb's,
    // under o_db_bleed_parent), a burn, a poison, acid. None of them, whatever their length, is stretched.
    private static bool DamagesByTurns(int obj)
    {
        if (_bleed == -2)
        {
            _bleed = Gm.AssetGetIndex("o_db_bleed_parent");
            _fire = Gm.AssetGetIndex("o_db_fire");
            _poison = Gm.AssetGetIndex("o_db_poison");
            _acid = Gm.AssetGetIndex("o_db_acid");
        }
        return IsKindOf(_bleed, obj) || IsKindOf(_fire, obj) || IsKindOf(_poison, obj) || IsKindOf(_acid, obj);
    }

    // Whether an object is the kind (or one of its children): none if there's no such object.
    private static bool IsKindOf(int kind, int obj) => kind >= 0 && (obj == kind || Gm.ObjectIsAncestor(obj, kind));

    // The hold across one stretch of code, nested-safe: the last one out lifts it.
    private sealed class HoldScope : IDisposable
    {
        public HoldScope() => _held++;

        public void Dispose() => _held--;
    }
}
