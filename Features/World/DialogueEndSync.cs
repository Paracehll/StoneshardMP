using StoneForge;
using StoneshardMP.Net;

namespace StoneshardMP.Features.World;

// A cutscene dialogue's end is the whole story's word. The road-side chapel's ambush - the cutscene dialogue
// crossroad_chapel_cutscene - runs in the game whose dialogue carries it: its fragments start the cutscene,
// the priest's bolt stops it and drops the bandit it is aimed at, bandit_agro(true) turns the rest hostile,
// the quest's progress is set, and the dialogue ends. Every game in the place replays the story's steps and
// runs its own copy of the dialogue - its own trigger's, its own window - but a copy here can stall where the
// talker's ran on: the bolt that stops this cutscene is the host's priest's doing (his anim, his
// cutscene_shot_crossbow, over the mirror's), so our copy waits at the crossbow step for a shot that never
// comes - its cutscene holding every input, its bandits passive, the turn never coming. CutsceneReleaseSync's
// word - the cutscene's own stop - comes too early for this: the bolt stops the cutscene while the talker's
// dialogue still has fragments to run, before our copy has reached the cutscene, and our own start then spends
// the skip that word earned.
// So the dialogue's end is the word: any game whose dialogue is destroyed with its end set - its conversation
// ran to the end; a listener's or a yielded window is retired with the end unset (TalkSync), and one closed
// mid-conversation never sets it - tells everyone the dialogue's root (DialogueEndedPacket). A game the word
// reaches puts its own copy of a cutscene dialogue whose end is known right: the cutscene on it stopped (the
// game's own scr_cutscene_stop, its controller's stop event running whole), its window of that same dialogue
// closed quietly (TalkSync's Retire - a monologue, not ended: the destroy's scr_global_turn and first-talk
// word both passed by, its destroy's own doing still running - movement unlocked, the camera back on the
// player), and where the story ends in battle, the battle entered: the game's own bandit_agro over this
// game's own bandits - the script's object indices find them here as they do in the talker's game, the
// chapel's duelist on the priest's side - the camera back on the player. The bolt's kill is not repeated
// here: it fell in the talker's game as the host's units' deaths fall everywhere, and repeating it - a
// second bolt, an HP forced down - would risk a bandit neither world has.
public sealed class DialogueEndSync
{
    // The cutscene dialogue whose end is known here, and what its end does in a game the word reaches: the
    // chapel's ambush ends in battle, and the word releases the copy stalled at the crossbow step. A
    // dialogue's end not named here releases nothing - most conversations end where they ran, with nothing
    // for another game to put right.
    private const string ChapelCutscene = "crossroad_chapel_cutscene";

    private readonly ModContext _context;
    private readonly Session _session;

    public DialogueEndSync(ModContext context, Session session)
    {
        _context = context;
        _session = session;
        session.On<DialogueEndedPacket>(Ended);
        // The dialogue window's destroy, while it still lives: what the window was when it was destroyed -
        // ended, and of which dialogue - is read here, the game's own destroy doing running after.
        context.OnCode("gml_Object_o_dialogue_Destroy_0", before: (self, _) =>
        {
            Announce(self);
            return false;
        });
    }

    // A dialogue destroyed with its end set: its conversation ran to the end - told to everyone by its root.
    // (A window retired by TalkSync, or closed mid-conversation, is not ended: nothing goes.)
    private void Announce(Instance self)
    {
        if (!self.Exists || !_session.Connected)
            return;
        GmValue ended = self.Get("dialogue_ended");
        if (ended.Kind != GmKind.Bool || !ended.AsBool)
            return;
        GmValue root = Game.CallScript("scr_dialogue_get_root_name", default);
        if (root.Kind != GmKind.String)
            return;
        if (root.AsString == ChapelCutscene)
            _context.Log("Our chapel cutscene's dialogue ended: the others are told to release theirs");
        _session.Send(new DialogueEndedPacket(root.AsString));
    }

    // A dialogue ended somewhere: a cutscene dialogue whose end is known here puts this game's copy of it
    // right - the cutscene stopped, the window closed, and where the story ends in battle, the battle
    // entered over this game's own units.
    private void Ended(RemotePlayer from, DialogueEndedPacket packet)
    {
        if (!Gm.InGame || packet.Root != ChapelCutscene)
            return;
        // Our window of the same dialogue - the copy stalled here - closed quietly (TalkSync's Retire): a
        // monologue, not ended, so the destroy's scr_global_turn and first-talk word both pass by, while its
        // destroy's own doing still runs - movement unlocked, the camera back on the player. The cutscene of
        // it on here stopped with it - the game's own stop, its controller's stop event running whole; the
        // chapel's cutscene starts from the dialogue's own step, so a cutscene on while the window is open
        // is its, and one running elsewhere - another room's, another story's - is not this word's to stop.
        // (If this is our own stalled copy's, CutsceneReleaseSync's end-of-cutscene word for it goes out
        // after - harmless: the scene is over wherever that word reaches.)
        bool ours = false;
        Instance panel = Game.CallBuiltin("instance_find", (int)GameObjectId.o_dialogue, 0).AsInstance;
        if (panel.Exists)
        {
            GmValue root = Game.CallScript("scr_dialogue_get_root_name", default);
            if (root.Kind == GmKind.String && root.AsString == packet.Root)
            {
                ours = true;
                if (CutsceneGuard.CutsceneOn())
                    Game.CallScript("scr_cutscene_stop", default);
                if (panel.Get("topic").IsUndefined)
                    panel.Set("topic", "");
                panel.Set("is_monologue", true);
                panel.Set("dialogue_ended", false);
                panel.Destroy();
            }
        }
        // Into battle - the story's end reaching a game that came to the chapel late as much as one stalled
        // in it: the game's own bandit_agro(true), the bandits hostile to the player here, the chapel's
        // duelist on the priest's side, over this game's own bandits (the script's object indices find them
        // here as they do in the talker's game; where the room is not loaded, there is nothing to turn).
        Game.CallScript("scr_npc_lines_black_tablet_bandit_agro", default, true);
        if (ours)
            Game.CallScript("scr_camera_set_target", default, (int)GameObjectId.o_player);
        _context.Log($"{from.Name}'s {packet.Root} ended: ours released, the battle entered");
    }
}
