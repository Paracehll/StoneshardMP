using System;
using System.Collections.Generic;
using StoneForge;

// The scripts the rule rides: every long-lasting status is made, refreshed or extended through one of these - the
// making (scr_effect_create, which scr_modifier_change makes its new modifiers with too), the refresh
// (scr_effect_update), the extension (scr_modifier_change's adding of turns to one already on). Each carries the
// turns it's to last as a plain number, which is the one the rule multiplies.
// (scr_effect_create and scr_effect_update are declared already - CombatSync hooks them; scr_modifier_change - SleepSync
// does. A script is declared once per assembly, and hooked as often as there is a use for it.)
[assembly: HookScript(nameof(Scripts.scr_modifier_change))]
// The saves: every buff a save keeps - the player's own (the character data's buff list), a unit's (its saved data's)
// - goes out through saveSelfBuffs and comes back through loadSelfBuffs, eight entries a buff, its turns the second
// of them.
[assembly: HookScript(nameof(Scripts.saveSelfBuffs))]
[assembly: HookScript(nameof(Scripts.loadSelfBuffs))]

namespace StoneshardMP.Features.Clock;

// How many turns the long-lasting statuses take, over their own: the "Status length" rule (MpSettings) - automatic,
// the players in the world now, as the day's length is (TurnTime.StatusLength), or manual, the slider as it's set.
// The game's statuses are made with a number of turns each - a road altar's blessing 1440, the sleep's vigor 80 to
// 1500, a drug's or a training's or a medicine's its own - and this multiplies that as each is made, refreshed or
// extended: at 2, every blessing, meal, drug, training and artifact's effect on anyone lasts twice as many turns.
// A change of the rule in play stretches or shrinks the ones already on by the same share (1 to 2 doubles what's
// left of every one of them), so a status made under the old rule comes out as if it had been made under the new
// - and a join or a leave of the party is such a change, by the share, never the whole rule over what's on.
// Only the long ones: a status of under 60 turns - the fight's stances, stuns, bleeds and poisons - is as the game
// has it, and anything that damages by the turn is too (its ticks aren't for stretching), whatever its length -
// and the caravan's settling cooldown is (its turns are the price of the trip in days, the game's own word), and
// so is a drug's withdrawal reaction (the Aftermath it leaves, its turns the drug's price, the game's own word).
// A save's statuses go out with their turns as their own (og = what runs over the word, current / multi) - the
// save's buff lists converted on the way out (saveSelfBuffs) and stretched by the rule as it stands on the way in
// (loadSelfBuffs: the making's own stretch, done on the list, the makes it leads to being is_load's for the hooks
// to stand down from, and the list put back after - it's the character data's own, or a world object's saved one).
// No word of the rule is kept anywhere: the turns carry their base with them, wherever the character or the world
// does - and a room loaded long after a change of the rule is stretched as rightly as one loaded the moment of it.
// The word the hooks stretch with is the word as the last tick applied it, not the live one, and the tick that
// rescales what's on is the one that moves the word: one atomic step, so a status made the frame a change arrives
// is stretched by the old word and rescaled by the share to the new - once, never both (the whole rule again over
// what it had already stretched was the doubling a join or a leave in flight gave).
public sealed class StatusLength
{
    // From here up, a status counts as long-lasting: the sleep's vigor at its shortest (80) is the least of the
    // family; the fight's own - stances, stuns, bleeds, poisons - lives under it.
    private const int LongDuration = 100;
    // Set on an effect once rescaled: it stays one of the long ones even if shrunk under LongDuration (ticked down
    // since), so a later rescale still finds it.
    private const string LongMark = "mpLongStatus";
    // A save keeps a buff in eight entries - its object's name first, its turns second.
    private const int Stride = 8;
    // How many frames with no room change before a load's effects are taken to be all there.
    private const int SettleFrames = 30;

    private readonly Func<double> _statusLength;
    // The rule as it was last applied: the word the hooks stretch with, and the word the ones on run over - a change
    // rescales by the share between it and the live rule, and moves it (both at once, at the tick).
    private double _applied;
    // Whether a world was up the frame before: the edge into one is a save's (or a new game's) load.
    private bool _wasInGame;
    // A load under way, and the settled frames it has had: the word is pinned to the rule as it stands before the
    // load's effects are taken to be all there, not left whatever the last game left it.
    private bool _loading;
    private int _settled;
    // The turns a load's list had as it came (by the entry they stand at): put back after the load has read them,
    // for the list is saved data - the character's own buff list, or a world object's - not ours to keep stretched.
    private readonly Dictionary<int, double> _read = new();
    private readonly ModContext _context;
    // The game's one object every effect descends from (c_buff), for sweeping them all on a change.
    private int _buffs = -2;
    // The effects that damage by the turn, by their object (a bleed of any limb, a burn, a poison, acid).
    private static int _bleed = -2, _fire = -2, _poison = -2, _acid = -2;
    // The caravan's settling cooldown (and its kind's own), by its object: never the rule's to stretch.
    private static int _caravanCd = -2;
    // The withdrawal reactions - the Aftermath each drug leaves when its turns run out (al'qud's, hornet honey's,
    // nikkaf's, paregoric's, the bad trip's) - by their objects: never the rule's to stretch.
    private static int _afterAlqud = -2, _afterHoney = -2, _afterNikkaf = -2, _afterParegoric = -2, _afterHungover = -2;
    // (While held, the hooks stand down: the durations the mod puts on from the others' games are those games'
    // word already, the rule's work done where they were made. Held only across a call.)
    private static int _held;

    public StatusLength(ModContext context, Func<double> statusLength)
    {
        _context = context;
        _statusLength = statusLength;
        _applied = Math.Max(1.0, statusLength());
        Scripts.scr_effect_create.Before(context, Stretch);
        Scripts.scr_effect_update.Before(context, StretchRefresh);
        Scripts.scr_modifier_change.Before(context, StretchModifier);
        Scripts.saveSelfBuffs.After(context, SaveAsTurns);
        Scripts.loadSelfBuffs.Before(context, LoadStretched);
        Scripts.loadSelfBuffs.After(context, LoadRestored);
        // (A load in place may never leave the game: the save being read says so too.)
        SaveData.OnLoaded(context, _ => BeginLoad());
    }

    private void BeginLoad()
    {
        if (_loading)
            return;
        _loading = true;
        _settled = 0;
    }

    /// <summary>Holds the rule off while it's held: the durations the mod puts on inside the hold are the world's
    /// word already (another game's, the rule's work done where they were made) - not to stretch again.</summary>
    public static IDisposable Hold() => new HoldScope();

    // The rule the hooks stretch with: the word as the last tick applied it (1, the game's own, at the least) -
    // not the live one. The live word is read at the tick alone, which rescales what's on and moves the word in
    // the one step: a fresh making between a change arriving and its tick stretches by the old word and the tick
    // rescales it by the share - once, to where a making under the new word would have put it. Stretched by the
    // new word there and then, the same tick would have multiplied the share over it again.
    private double Current() => _applied;

    // The turns of an effect being made (scr_effect_create(effect, duration, ...)), stretched by the rule.
    private bool Stretch(ScriptCall call)
    {
        // (The load's word is the game's is_load, at its eighth argument - and it comes as the game's true or false,
        // a boolean, not a number: read as a real only, it read as nothing, and every load's word was taken for a
        // fresh making and stretched - which was the statuses doubling again on every reload into the world. The
        // load's stretch is done on the saved list instead (loadSelfBuffs): what a load makes here is to stand down
        // for, whatever the word.)
        // (Looked at first: a load at 1x of a save made at 2x has to be noticed too.)
        bool isLoad = call.Args.Length > 7 && call.Args[7].Kind is GmKind.Real or GmKind.Bool && call.Args[7].AsBool;
        if (isLoad)
            BeginLoad();
        if (isLoad || _held > 0 || call.Args.Length < 2 || Current() == 1)
            return false;
        double duration = call.Args[1].Kind == GmKind.Real ? call.Args[1].AsReal : -1;
        if (duration < LongDuration || StaysAsMade(call.Args[0].AsInt))
            return false;
        // (A remake of what's on - the game's buff trigger and buff change remake an effect with its own current
        // duration as a room or a location loads - isn't a fresh application either: stretching it again was the
        // doubling every enter and exit of a map gave a client's statuses.)
        bool remake = RemakeOfWhatIsOn(call, 2, 0, duration);
        if (remake)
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

    // The turns an effect is refreshed to (scr_effect_update(effect, target, duration, ...)), stretched by the
    // rule - unless the call remakes what's on with the turns it already has, the rule's word already in them:
    // the game's refresh of what's on passing its own current duration, the rule over it again was what's left
    // multiplied by the whole rule anew (the making and the extending tell the same remake away).
    private bool StretchRefresh(ScriptCall call)
    {
        if (_held > 0 || call.Args.Length < 3 || Current() == 1)
            return false;
        double duration = call.Args[2].Kind == GmKind.Real ? call.Args[2].AsReal : -1;
        if (duration < LongDuration || StaysAsMade(call.Args[0].AsInt))
            return false;
        if (RemakeOfWhatIsOn(call, 1, 0, duration))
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
        if (Math.Max(add, max) < LongDuration || StaysAsMade(call.Args[1].AsInt))
            return false;
        call.Args[2] = add * Current();
        call.Args[3] = max * Current();
        return false;
    }

    // A change of the rule in play: the long, turn-less statuses on stretch or shrink by the share between the two
    // (they're swept off every unit there is - culled ones too, off screen as they are). Out of the game there's
    // nothing on, so no rescale there - the coming of a world pins the rule instead.
    // Coming into a world, what's on arrives stretched by the rule as it stands (the load's own stretch, on the
    // saved lists): the word is pinned to it while the load's effects settle, that no word left over from the last
    // game rescales what came. No record of the rule travels with a save: the turns do, as their own.
    public void Tick()
    {
        // The rule as it lives now (the mode's word, the players over it or the slider's) - the tick alone reads it,
        // and a change of it rescales what's on and moves the stretching word in the one step (Current).
        double now = Math.Max(1.0, _statusLength());
        if (!Gm.InGame)
        {
            _wasInGame = false;
            _loading = false;
            _read.Clear();
            return;
        }
        if (!_wasInGame)
        {
            _wasInGame = true;
            BeginLoad();
        }
        bool changing = Rooms.IsChanging || Gm.InstanceExists(GameObjectId.o_smoothRoomChanger);
        if (_loading)
        {
            if (changing)
            {
                _settled = 0;
                return;
            }
            // (At once, so a making before the effects have settled stretches by the same word they carry.)
            if (_settled == 0)
                _applied = now;
            if (++_settled < SettleFrames)
                return;
            _loading = false;
        }
        if (now != _applied && _held == 0)
            Rescale(now);
    }

    // A save keeps a buff in eight entries - its object's name first, its turns second. This walks a saved list,
    // handing every long, turn-less status's turns to say with the entry they stand at: what it returns is written
    // back over them (null leaves the entry).
    private void WalkSaved(GmValue list, Func<int, double, double?> say)
    {
        if (list.AsDsList is not { Exists: true } saved)
            return;
        for (int at = 1; at < saved.Count; at += Stride)
        {
            if (saved[at - 1].Kind != GmKind.String || saved[at].Kind != GmKind.Real)
                continue;
            int obj = Gm.AssetGetIndex(saved[at - 1].AsString);
            double turns = saved[at].AsReal;
            if (obj < 0 || turns < LongDuration || StaysAsMade(obj))
                continue;
            if (say(at, turns) is { } written)
                Game.CallBuiltin("ds_list_set", saved.Id, at, written);
        }
    }

    // The save's own turns: what's on runs over the word as it was last applied - the rescale keeps every long,
    // turn-less status there is at its own turns over the one word - so the share out of it is the turns themselves
    // (og = current / multi). (A status another game's word put here - held, its work done where it was made -
    // comes out by our word instead of its own: the one cross-word save, a game apart.)
    private void SaveAsTurns(ScriptCall call)
    {
        if (_applied <= 1)
            return;
        double word = _applied;
        WalkSaved(call.Result, (_, turns) => turns / word);
    }

    // The load's stretch, on the list: the turns as saved - their own - by the rule as it stands. What the load
    // then makes is is_load's for the making hook to stand down from, and the game writes the turns it's given
    // back over the effect.
    private bool LoadStretched(ScriptCall call)
    {
        _read.Clear();
        if (call.Args.Length < 1)
            return false;
        double rule = Math.Max(1.0, _statusLength());
        if (rule == 1)
            return false;
        WalkSaved(call.Args[0], (at, turns) =>
        {
            _read[at] = turns;
            return turns * rule;
        });
        return false;
    }

    // The list put back to the turns as they came: what the load read is the game's own business, the data it read
    // is the save's (the character's own buff list, or a world object's - either saved again as it stands).
    private void LoadRestored(ScriptCall call)
    {
        if (_read.Count == 0 || call.Args.Length < 1 || call.Args[0].AsDsList is not { Exists: true } list)
            return;
        foreach (var (at, turns) in _read)
            Game.CallBuiltin("ds_list_set", list.Id, at, turns);
        _read.Clear();
    }

    // What's on stretched or shrunk from the applied word to the new one, which becomes the applied.
    private void Rescale(double now)
    {
        if (_buffs < 0)
            _buffs = Gm.AssetGetIndex("c_buff");
        if (_buffs < 0)
            return;
        double ratio = now / _applied;
        int stretched = 0;
        foreach (Instance effect in Instances.All(_buffs, true))
        {
            if (!effect.Exists)
                continue;
            GmValue duration = effect.Get("duration");
            if (duration.Kind != GmKind.Real
                || duration.AsReal < LongDuration && effect.Get(LongMark).Kind != GmKind.Real
                || StaysAsMade(effect.Get("object_index").AsInt))
                continue;
            effect["duration"] = Math.Round(duration.AsReal * ratio);
            effect[LongMark] = 1;
            stretched++;
        }
        // _context.Log($"Status length now {now:0.0#}x over {_applied:0.0#}x: {stretched} status effect(s) rescaled by {ratio:0.0#}.");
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

    // Whether an effect is the caravan's settling cooldown (o_db_caravan_cd, or one of its kind) - the rest it takes
    // before it can set out again, its turns the game's own word for the trip's price in days: never stretched.
    private static bool IsCaravanCooldown(int obj)
    {
        if (_caravanCd == -2)
            _caravanCd = Gm.AssetGetIndex("o_db_caravan_cd");
        return IsKindOf(_caravanCd, obj);
    }

    // Whether an object is the kind (or one of its children): none if there's no such object.
    private static bool IsKindOf(int kind, int obj) => kind >= 0 && (obj == kind || Gm.ObjectIsAncestor(obj, kind));

    // Whether an effect is a drug's withdrawal reaction - the Aftermath it leaves when its turns run out (al'qud's,
    // hornet honey's, nikkaf's, paregoric's, the bad trip's - o_db_drug_hungover), each by its object: its turns the
    // game's own word for what the drug costs when it comes down, never the rule's to stretch.
    private static bool IsDrugWithdrawal(int obj)
    {
        if (_afterAlqud == -2)
        {
            _afterAlqud = Gm.AssetGetIndex("o_db_drug_alqud");
            _afterHoney = Gm.AssetGetIndex("o_db_drug_honey");
            _afterNikkaf = Gm.AssetGetIndex("o_db_drug_nikkaf");
            _afterParegoric = Gm.AssetGetIndex("o_db_drug_paregoric");
            _afterHungover = Gm.AssetGetIndex("o_db_drug_hungover");
        }
        return obj == _afterAlqud || obj == _afterHoney || obj == _afterNikkaf
            || obj == _afterParegoric || obj == _afterHungover;
    }

    // What the rule leaves as the game made it, whatever its length: the ones that damage by the turn, the caravan's
    // settling cooldown, and a drug's withdrawal reaction.
    private static bool StaysAsMade(int obj) => DamagesByTurns(obj) || IsCaravanCooldown(obj) || IsDrugWithdrawal(obj);

    // The hold across one stretch of code, nested-safe: the last one out lifts it.
    private sealed class HoldScope : IDisposable
    {
        public HoldScope() => _held++;

        public void Dispose() => _held--;
    }
}
