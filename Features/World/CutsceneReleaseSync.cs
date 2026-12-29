using StoneForge;
using StoneshardMP.Net;

namespace StoneshardMP.Features.World;

// A cutscene must not outlive its talker. A story's cutscene - the dialogue's own doing, Verren walking Gwynel's
// house and down to its lab - runs where its dialogue runs: the talker's game, whose answers move it on. Its
// steps are shared story (QuestSync: scr_rewards_find_guinnel_*), so every game here replays them: a client's
// game starts its own copy of the cutscene (o_cutscene_controller's cutscene_on, scr_is_cutscene's first clause
// holding every input), and what stops it there is the same local doing the talker's is - an NPC's walk arriving
// (scr_verren_guinnel_leave), an animation's end, a dialogue's sequence finishing. Where that doing doesn't come
// to it - the walk's NPC not there to walk, the stopper gone with what it waited on - the client sits
// cutscene-bound while the talker's scene has long ended: the report, a client stuck in the cutscene, unable to
// leave it, the host waiting on a turn that never comes. (CutsceneGuard stops one whose room ends; this stops
// one whose talker has.)
// So the talker's end is the word. A cutscene our own game's story started - not one another's shared step is
// replaying here, which SharedWorld.ApplyingNews tells - ending is told to everyone (CutsceneReleasePacket),
// and every game it reaches releases the cutscene on it: the game's own scr_cutscene_stop, its controller's
// stop event running whole (the floor targets move again, a dialogue waiting on the cutscene goes on), the
// camera back on the player as any cutscene's end puts it (CutsceneGuard's room-end does the same). One the
// game is already putting right itself - a sleep's own, flagged for its recovery (checkTimeskipCutsceneFinish) -
// is left to it. And the word stands after the scene: a game not yet in the cutscene when it goes - a shared
// step applied late, a story's later cutscene step replayed after the scene ended - skips the cutscene such a
// replay would start rather than stand in one whose talker is gone: the step's own doing goes on (its quest
// progress, its NPCs), only the controller's start - the cutscene_on holding every input - is passed by. The
// skip is spent when our own story starts a cutscene of its own.
public sealed class CutsceneReleaseSync
{
    private readonly ModContext _context;
    private readonly Session _session;
    // Whether the cutscene on now was started by our own game's story - our dialogue's own doing, our own
    // trigger's - rather than by replaying another player's shared step: ours to end, and its end the word
    // the others' copies wait on.
    private bool _ours;
    // Whether the talker's word has said a scene is over: from then on a cutscene our own replaying of the
    // talker's shared steps would start is skipped (Started) - the step's own doing going on without the
    // controller's start holding every input. Spent when our own story starts one.
    private bool _skip;

    public CutsceneReleaseSync(ModContext context, Session session)
    {
        _context = context;
        _session = session;
        session.On<CutsceneReleasePacket>(Released);
        // (The cutscene controller's two user events - every way in comes down to them: scr_cutscene_start,
        // scr_cutsceneStart and the game's own with-blocks start it; scr_cutscene_stop, its alarms, the
        // controllers' and dialogues' ends stop it. The start is read, and passed by where the talker's word
        // has released the scene; the stop is read, never skipped.)
        context.OnCode("gml_Object_o_cutscene_controller_Other_10", before: (_, __) => Started());
        context.OnCode("gml_Object_o_cutscene_controller_Other_11", before: (_, __) => { Stopped(); return false; });
    }

    // A cutscene starting: ours if our own story started it (our dialogue's action, our trigger's) - not one
    // another player's shared step is being replayed here (QuestSync applies those under SharedWorld's flag).
    // Ours runs, and its ending the word the others' copies wait on; a replayed one whose scene the talker's
    // word has already ended is skipped - the step's own doing goes on, only the controller's start (every
    // input held) is passed by.
    private bool Started()
    {
        if (!SharedWorld.ApplyingNews)
        {
            // Our own story's cutscene - a new one: the released word's skip is spent with the scene it
            // released.
            _ours = true;
            _skip = false;
            return false;
        }
        _ours = false;
        if (_skip)
        {
            _context.Log("A shared story step's cutscene is skipped - the talker's scene it plays ended before ours came to it");
            return true;
        }
        return false;
    }

    // A cutscene ending: ours to end - the talker's, the game whose dialogue was advancing it - its end told
    // to everyone, so the games showing a cutscene of it are released instead of standing blocked for the
    // room's whole stay. (A mirror's own ending - its walk arrived, its animation finished - says nothing:
    // the talker's word has already gone, or is yet to.)
    private void Stopped()
    {
        bool ours = _ours;
        _ours = false;
        if (ours && _session.Connected)
        {
            _context.Log("Our cutscene ended: the others are told to release theirs");
            _session.Send(new CutsceneReleasePacket());
        }
    }

    // The talker's cutscene ended: the word stands - a replayed cutscene from now on is skipped (Started) -
    // and ours released where one is on: the game's own stop, its controller's stop event running whole, the
    // camera back on the player. Before it runs, ours is taken back: the stop's own event must not tell of an
    // end that is this word's doing.
    private void Released(RemotePlayer from, CutsceneReleasePacket packet)
    {
        if (!Gm.InGame)
            return;
        _skip = true;
        if (!CutsceneGuard.CutsceneOn())
            return;
        _ours = false;
        _context.Log($"{from.Name}'s cutscene ended: ours released, the camera back on the player");
        Game.CallScript("scr_cutscene_stop", default);
        Game.CallScript("scr_camera_set_target", default, (int)GameObjectId.o_player);
    }
}