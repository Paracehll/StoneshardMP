using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Net;

// The priest's every showing and hiding goes through these (the game's one word for it): watched
// here for the flicker's report, and the hide itself skipped mid-ritual - see the class below.
[assembly: HookScript(nameof(Scripts.scr_unitRenderHiddenUpdate))]
[assembly: HookScript(nameof(Scripts.scr_invis_enable_npc))]

namespace StoneshardMP.Features.Quests;

// The BlackTablet ritual at the road-side cemetery is run by every game that has it: the ritual
// controller's turn tick (o_BlackTablet_ritual_controller's Other_12) writes the wave's quest step,
// advances the wave's turn tile, spawns the next wave and - after the third - the last zombies, and
// feeds the graveyard's morale and the dead around the priest; and the priest's own check (his
// Alarm_5) walks him to the circle and destroys him when the ritual is on and he stands outside the
// circle's room. But a place has one owner (AreaOwnership): the owner's game runs all of it, and
// what it produces - quest steps (QuestSync), the wave tiles (WorldSync), the units it spawns
// (AreaUnits) - is shared with the followers. A follower running the same logic on top is a
// duplicate: its writes repeat the owner's - the log fills with the same PrepareRitual and
// FirstWave from both games - and the waves it spawns locally are copies the owner's roster has no
// room for, its Tidy taking them away again. So the follower's controller stays quiet: its tick
// and its alarm skipped while it follows, the owner's running alone.
// The priest going missing mid-ritual - the report: him appearing and disappearing in the circle -
// was the game's own logic against itself, not the sharing's (it came back on a game with no
// followers in it at all, the host alone), and the traces pinned the fight's turn-taking: shown at
// his work, his floor's word (current_floor, in his tile's data) read H1 against his counter
// (myfloor_counter) read S1, and the village routine (o_village_standing's Other_10) hid him for
// the disagreement - off the map, flattened, into "transition" - then showed him again the turn
// the two agreed, while the routine's own transfer (its tail, over next_floor and
// choose_right_floor's chain) set the word back between the two, and the disagreement came anew:
// hidden and shown, turn after turn, while his ritual's word asked the opposite - his Alarm_5's
// ritual branch shows him at the circle, sets his floor to "S1" and sends him to work. So the
// routine's hide is now skipped for him while the ritual is on (scr_invis_enable_npc, Before): he
// stands in the circle as the ritual asks, the transfer counts on its own behind him, and the
// night ritual's own staging (his ai off, the ritual's words) and the cutscene's show are left to
// the game. His whole life stays told, on every game's word - the making (Create), the ending
// (Destroy), the alarm's running mid-ritual (Alarm_5), and every flip of his hidden mark
// (scr_unitRenderHiddenUpdate - the game's one way of showing and hiding a unit) - each with his
// state at the moment: where he stands, whether he's shown, what he's doing, and the two floor
// words set against each other. The ways he can go in a shared world stay traced too: his Alarm_5's
// own destruction while the ritual is on, the quest's kill trigger's kill_npcs (the ritual's
// failure), his leaving the owner's scanned enemies (AreaUnits' roster trace), and the owner finding
// no priest among its enemies mid-ritual (Tick).
public sealed class BlackTabletRitualGuard
{
    // The room the ritual circle stands in - the priest's Alarm_5 destroys him outside it while the ritual is on.
    private const string CircleRoom = "r_RoadsideCemeteryMid";
    // (The owner's priest check, throttled: the ritual is on for minutes, and the enemies' whole list
    // is walked every frame by AreaUnits' own scan already - once in a while is enough to say of.)
    private const long CheckMs = 250;
    // (The priest's own traces, throttled: a hide-and-show fight runs every turn of the ritual, and
    // once in a second says enough - the counts tell the rest.)
    private const long TraceMs = 1000;

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    // (The follower's controller's quieting, and the owner's missing priest: said once at the change, not every turn.)
    private bool _quieted;
    private bool _priestGone;
    private long _nextCheck;
    // (The priest's whole life, told as it goes: how many made since we came in, the flips of his
    // hidden mark and when each was last said, the alarm's last said, and his object's index.)
    private int _made;
    private int _flips;
    private long _nextFlipSay;
    private long _nextAlarmSay;
    // (The hides skipped for him mid-ritual, and when the last skip was said.)
    private int _hidesSkipped;
    private long _nextHideSay;
    private int _priestObject = -1;

    public BlackTabletRitualGuard(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        // The follower's ritual controller stays quiet - the turn tick, which drives the wave's quest
        // steps, the wave spawns and the graveyard's upkeep, is the owner's to drive: skipped while
        // we follow, its quieting said once.
        context.OnCode("gml_Object_o_BlackTablet_ritual_controller_Other_12", before: (self, _) =>
        {
            if (!Quiet())
            {
                _quieted = false;
                return false;
            }
            if (!_quieted)
            {
                _quieted = true;
                _context.Log($"Following {OwnerName()}: the ritual controller's turn tick is skipped here - {OwnerName()}'s game runs it");
            }
            return true;
        });
        // (And the wave alarm with it - the quest steps it writes are the owner's to write, the same
        // ones over the same synced wave tile.)
        context.OnCode("gml_Object_o_BlackTablet_ritual_controller_Alarm_0", before: (self, _) => Quiet());
        // The priest's own check while the ritual is on: the game's Alarm_5 destroys him when the
        // priest is dead and the kill is asked for, or when the ritual is on and he stands outside
        // the circle's room - said here, with what it goes by and who we are to the place, before
        // the game's destroy runs: the flicker's candidate, and the room says whose game's priest went.
        // (No connection asked: the report came on a game alone, and the alarm's running is told
        // mid-ritual there too - once in a second, with his whole state, for the hide-and-show fight.)
        context.OnCode("gml_Object_o_npc_priest_RC_Alarm_5", before: (self, _) =>
        {
            if (!Gm.InGame
                || !Game.CallScript("scr_npc_lines_black_tablet_is_ritual_stage", default).AsBool)
                return false;
            long now = Environment.TickCount64;
            if (now >= _nextAlarmSay)
            {
                _nextAlarmSay = now + TraceMs;
                _context.Log($"The priest's alarm runs mid-ritual: {Vitals(self)}");
            }
            GmValue room = self.Get("room");
            if (room.IsUndefined)
                return false;
            string roomName = Game.CallBuiltin("room_get_name", room).AsString;
            bool priestdead = Game.CallScript("scr_dialogue_complete", default, "__blacktablet_priestdead_flag").AsBool;
            int kill = Game.CallScript("scr_quest_get_progress", default, "BlackTablet", "BlackTablet_Kill").AsInt;
            if ((priestdead && kill != 0) || roomName != CircleRoom)
                _context.Log($"The priest destroys itself here, mid-ritual: in {roomName}"
                    + $"{(roomName == CircleRoom ? ", the circle's room" : ", not the circle's room")}"
                    + $", priest dead {priestdead}, Kill {kill}, {Us()}");
            return false;
        });
        // The priest's whole life, told as it goes - the flicker's own report: him made and ended,
        // made and ended, while he stands in the circle's room. The making is told after the game's
        // Create (his own variables - his floor list, his state - are his by then); the ending
        // before the game's Destroy (he is still whole to read). (The game's quiet destroy -
        // instance_destroy_enemy_not_execute - skips the Destroy event, so an ending that way is
        // seen by the next making's word, not by this one.)
        context.OnCode("gml_Object_o_npc_priest_RC_Create_0", after: (self, _) =>
        {
            if (!Gm.InGame)
                return;
            _made++;
            _context.Log($"The priest is made (the {_made}th since we came in): {Vitals(self)}");
        });
        context.OnCode("gml_Object_o_npc_priest_RC_Destroy_0", before: (self, _) =>
        {
            if (!Gm.InGame)
                return false;
            _context.Log($"The priest's Destroy runs: {Vitals(self)}");
            return false;
        });
        // Every flip of his hidden mark - the game's one way of showing and hiding a unit (the
        // ritual's show goes through it, and so does every floor-sync's hide): told once in a
        // second with the count, his state at the flip. The mark is read before the game's own
        // word runs, so a call that changes nothing is not a flip and not said.
        Scripts.scr_unitRenderHiddenUpdate.Before(context, call =>
        {
            if (!Gm.InGame || call.Args.Length < 2)
                return false;
            int priestObject = PriestObject();
            if (priestObject < 0)
                return false;
            Instance priest = Instance.Of(call.Args[0]);
            if (priest.IsNone || !priest.Exists || priest.Get("object_index").AsInt != priestObject)
                return false;
            bool hidden = call.Args[1].AsBool;
            if (priest.Get("isHidden") is { IsUndefined: false } was && was.AsBool == hidden)
                return false;
            _flips++;
            long now = Environment.TickCount64;
            if (now < _nextFlipSay)
                return false;
            _nextFlipSay = now + TraceMs;
            _context.Log($"The priest goes {(hidden ? "hidden" : "shown")} ({_flips} flip(s) so far): {Vitals(priest)}");
            return false;
        });
        // The fight itself, ended: the village routine's hide of the priest mid-ritual. His floor's
        // word (current_floor, in his tile's data) and his counter (myfloor_counter) disagree through
        // the ritual - the routine's own transfer moves the word between the hide and the show, over
        // next_floor and choose_right_floor's chain - and Other_10 hides him for the disagreement and
        // shows him again for the agreement, turn after turn: the flicker. The hide is skipped for
        // him while the ritual is on, so he stands in the circle as his ritual's own word (his
        // Alarm_5's ritual branch) asks; the night ritual's own staging (his ai off, the ritual's
        // words) and the cutscene's show - the call's second word true - are left to the game.
        Scripts.scr_invis_enable_npc.Before(context, call =>
        {
            if (!Gm.InGame)
                return false;
            int priestObject = PriestObject();
            if (priestObject < 0)
                return false;
            Instance self = call.Self;
            if (!self.Exists || self.Get("object_index").AsInt != priestObject)
                return false;
            // (The game's hide body runs only when the call's second word is no true - anything given
            // as true, the cutscene's show at the walk's end, is the game's own, left to it.)
            GmValue second = call.Args.Length >= 2 ? call.Args[1] : GmValue.Undefined;
            bool given = second.Kind == GmKind.Bool ? second.AsBool
                : second.Kind == GmKind.Real && second.AsReal != 0;
            if (given)
                return false;
            if (!Game.CallScript("scr_npc_lines_black_tablet_is_ritual_stage", default).AsBool)
                return false;
            if (Game.CallScript("scr_npc_get_global_info", self, "ritual_active").AsBool)
                return false;
            _hidesSkipped++;
            long now = Environment.TickCount64;
            if (now >= _nextHideSay)
            {
                _nextHideSay = now + TraceMs;
                _context.Log($"The priest's hide is skipped mid-ritual ({_hidesSkipped} time(s) so far): {Vitals(self)}");
            }
            return true;
        });
        // The quest's kill trigger running kill_npcs - the ritual failed (the priest or the captive
        // dead with the kill asked for), and the ritual's NPCs go with it: said, so a failure's
        // aftermath isn't mistaken for the flicker's.
        context.OnCode("gml_Object_o_quest_location_trigger_BlackTablet_Kill_Alarm_0", before: (self, _) =>
        {
            if (!Gm.InGame
                || Game.CallScript("scr_quest_get_progress", default, "BlackTablet", "BlackTablet_Kill").AsInt != 0)
                return false;
            bool priestdead = Game.CallScript("scr_dialogue_complete", default, "__blacktablet_priestdead_flag").AsBool;
            bool captivedead = Game.CallScript("scr_dialogue_complete", default, "__blacktablet_captivedead_flag").AsBool;
            if (priestdead || captivedead)
                _context.Log($"The quest's kill trigger runs kill_npcs - priest dead {priestdead}, captive dead {captivedead}"
                    + ": the ritual's NPCs go, the ritual failed");
            return false;
        });
    }

    // Whether the place's ritual logic is the owner's to run and ours to skip: a follower, in a shared world.
    private bool Quiet()
        => Gm.InGame && _session.Connected && _inSharedWorld() && _ownership.Role == AreaRole.Follower;

    // The owner's missing priest, said once at the finding: the ritual is on - the priest belongs in
    // the circle - and no priest stands among the enemies here. The followers' copies of him go
    // with it (AreaUnits' Tidy - "Units here the owner doesn't have"); what took him out of this
    // game is the traces above' to say.
    public void Tick()
    {
        if (!Gm.InGame || !_session.Connected || !_inSharedWorld() || _ownership.Role != AreaRole.Owner)
        {
            _priestGone = false;
            return;
        }
        long now = Environment.TickCount64;
        if (now < _nextCheck)
            return;
        _nextCheck = now + CheckMs;
        if (!Game.CallScript("scr_npc_lines_black_tablet_is_ritual_stage", default).AsBool)
        {
            _priestGone = false;
            return;
        }
        int priest = Gm.AssetGetIndex("o_npc_priest_RC");
        if (priest >= 0 && Instances.All(GameObjectId.o_enemy).Any(unit => !unit.IsGone && unit.Get("object_index").AsInt == priest))
        {
            _priestGone = false;
            return;
        }
        if (!_priestGone)
        {
            _priestGone = true;
            _context.Log("The ritual is on, but no priest stands among the enemies here - the owner's roster has none,"
                + " and the followers' copies of him go with it (AreaUnits)");
        }
    }

    public void Clear()
    {
        _quieted = false;
        _priestGone = false;
        _nextCheck = 0;
        _made = 0;
        _flips = 0;
        _nextFlipSay = 0;
        _nextAlarmSay = 0;
        _hidesSkipped = 0;
        _nextHideSay = 0;
    }

    // The priest's object's index, looked up once.
    private int PriestObject()
    {
        if (_priestObject < 0)
            _priestObject = Gm.AssetGetIndex("o_npc_priest_RC");
        return _priestObject;
    }

    // The priest's word of himself at a moment: where he stands, whether he's shown, what he's
    // doing, and the two floor words the game sets him against - the ritual's says S1, his list of
    // floors says H1, and every floor-sync'd part of the game hides him for the mismatch.
    private string Vitals(Instance priest)
    {
        if (priest.IsNone || !priest.Exists)
            return "(the priest is gone)";
        GmValue room = priest.Get("room");
        string where = room.IsUndefined ? "?" : Game.CallBuiltin("room_get_name", room).AsString;
        bool shown = priest.Get("image_yscale") is { IsUndefined: false } yscale && yscale.AsReal != 0;
        string state = priest.Get("state") is { IsUndefined: false } s ? s.AsString : "?";
        int hp = priest.Get("HP") is { IsUndefined: false } h ? h.AsInt : -1;
        string list = priest.Get("myfloor_counter") is { IsUndefined: false } f ? f.AsString : "?";
        // (The two words are read the game's own way - the priest is the script's self, and the
        // script finds his data itself. Taking his data's map out of the game and back through a
        // call's words was the crash of the first ungated run: the map's word came back as nothing,
        // the game's own reader fell on it, and the access violation took the game with it.)
        // (The game's word for a missing key is 0, not nothing - so a word is read by its kind.)
        GmValue floor = Game.CallScript("scr_npc_get_global_info", priest, "current_floor");
        string current = floor.Kind == GmKind.String ? floor.AsString ?? "?" : "?";
        bool ritualActive = Game.CallScript("scr_npc_get_global_info", priest, "ritual_active").AsBool;
        bool aiOn = priest.Get("ai_is_on") is { IsUndefined: false } a && a.AsBool;
        return $"id {priest.Get("id").AsInt}, at {priest.Get("x").AsReal}/{priest.Get("y").AsReal}, in {where}"
            + $", {(shown ? "shown" : "hidden")}, HP {hp}, state {state}, floor {current} (his list {list})"
            + $", ai {(aiOn ? "on" : "off")}, ritual {(ritualActive ? "active" : "not")}";
    }

    // Who we are to the place, for the traces.
    private string Us() => _ownership.Role switch
    {
        AreaRole.Owner => "we run the place",
        AreaRole.Follower => "we follow here",
        _ => "alone here",
    };

    private string OwnerName()
        => _session.Players.FirstOrDefault(p => p.Slot == _ownership.Owner)?.Name ?? "slot " + _ownership.Owner;
}