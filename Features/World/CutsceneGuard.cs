using StoneForge;

namespace StoneshardMP.Features.World;

// A cutscene must not outlive its room. The game's cutscene controller (o_cutscene_controller) is persistent -
// the game's own sleep cutscene is left standing over a room change that way (scr_dialogue_cutscene_time_skip
// flags its checkTimeskipCutsceneFinish, and the controller's step stops the cutscene once the change is done,
// running the cutscene's delayed script with it) - so a room change while a cutscene is on carries cutscene_on
// into the next room. What stops a cutscene is the script that started it: the boar hunt's ghoul stops it at its
// animation's end (o_ghoul_large_quest's user event - the only scr_cutscene_stop in that flow), and a room's end
// takes the ghoul out before it can fire (the quiet removal at a floor's end, or the room's own going), leaving
// nothing to stop it: the controller stands in the next room with cutscene_on true, scr_is_cutscene's first
// clause blocks every input for good, the floor targets can't move and the turn never comes - the client sits
// unable to act while the host waits on its turn (the report: the boar hunt's cutscene, a room change under it,
// and the freeze after).
// So at a room's end a cutscene that's on is stopped - the game's own scr_cutscene_stop, and the camera back on
// the player as the ghoul's animation end puts it - the sleep's own left to the game's recovery (its flag set:
// the controller stops itself once the change is done, delayed script and all). And a room change asked for
// while one is on is said in the log, with the room it asked for, so what asks for one under a cutscene can be
// seen next time (who asked isn't the log's to say - the caller isn't in the call).
public sealed class CutsceneGuard
{
    private readonly ModContext _context;

    public CutsceneGuard(ModContext context)
    {
        _context = context;
        // A room's end, before the game tears it down: a cutscene on now is one the next room would keep.
        Rooms.OnLeaving(context, room =>
        {
            if (!Gm.InGame || !CutsceneOn())
                return;
            _context.Log($"{Game.CallBuiltin("room_get_name", room).AsString}'s end came with a cutscene on"
                + $"{(Gm.InstanceExists(GameObjectId.o_dialogue) ? ", a dialogue open with it" : "")} - the cutscene is"
                + " stopped, as its controller would stay on in the next room and block every input");
            Game.CallScript("scr_cutscene_stop", default);
            Game.CallScript("scr_camera_set_target", default, (int)GameObjectId.o_player);
        });
        // (A room change asked for while one is on - the room it asked for, said: what asks for one under a
        // cutscene is the freeze's other half, and its caller isn't in the call to say.)
        Scripts.scr_smoothRoomChange.Before(context, call =>
        {
            if (Gm.InGame && CutsceneOn()
                && call.Args.Length >= 1 && call.Args[0].Kind == GmKind.Real && call.Args[0].AsReal >= 0)
                _context.Log($"A room change to {Game.CallBuiltin("room_get_name", call.Args[0].AsReal).AsString}"
                    + " was asked for while a cutscene was on");
            return false;
        });
    }

    // A cutscene on that the game isn't already putting right itself (the sleep's own, flagged for its recovery)
    // - and so one worth releasing on the talker's word (CutsceneReleaseSync asks the same).
    internal static bool CutsceneOn()
    {
        if (!Gm.InstanceExists(GameObjectId.o_cutscene_controller))
            return false;
        Instance controller = Game.CallBuiltin("instance_find", (int)GameObjectId.o_cutscene_controller, 0).AsInstance;
        return controller.Exists && controller.Get("cutscene_on").AsBool
            && !controller.Get("checkTimeskipCutsceneFinish").AsBool;
    }

    // Whether the game is showing a cutscene - scr_is_cutscene's answer (its three marks: the cutscene
    // controller's flag, the no-click blocker with the UI hidden, the black overlay; asked with the player
    // as the script's self, whose arg0 stays false there), read here instead of called. The script's
    // compiled body reads its variables through the runner's own variable getter, and one of those reads
    // took a garbage entry for an instance and faulted in the engine - an access violation no C# catch can
    // hold (crash #4: the mod's HUD screens asked Game.IsCutscene every frame, and the day it faulted the
    // client went down mid-draw). The marks are asked through guarded builtins instead: instance_exists
    // (the object's form, as the game's own code uses it) gates each instance_find, and the variables are
    // read through Instance.Get - variable_instance_get, a separate engine entry - only on an instance
    // that exists.
    public static bool MarkedCutscene()
    {
        if (MarkedBy(GameObjectId.o_cutscene_controller, "cutscene_on", true))
            return true;
        if (MarkedBy(GameObjectId.o_gui_no_click, "show_ui", false))
            return true;
        return Gm.InstanceExists(GameObjectId.o_black_overlay);
    }

    // Where the mod's HUD screens hang - the game's HUD's own showing (ModUI.Hud: a game played, its UI
    // on, no cutscene), with the cutscene mark read without the script call that crashed: MarkedCutscene.
    public static bool HudShowing()
        => Gm.InGame && Game.Global["UI_is_on"].AsBool && !MarkedCutscene();

    // Whether an object's first instance carries the mark - its variable as the script reads it (the
    // script's obj.var is the first instance's), on an instance that exists.
    private static bool MarkedBy(GameObjectId obj, string variable, bool marked)
    {
        if (!Gm.InstanceExists(obj))
            return false;
        Instance first = Game.CallBuiltin("instance_find", (int)obj, 0).AsInstance;
        return first.Exists && first.Get(variable).AsBool == marked;
    }
}