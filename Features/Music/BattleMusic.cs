using System;
using System.Linq;
using StoneForge;

namespace StoneshardMP.Features.Music;

// Battle music while anyone here fights: the game asks whether to play it only at certain moments - a world turn, an
// enemy deciding to attack in its own game - and another player's fight, or the owner's units' (copies here, which
// decide nothing), never asked it. Twice a second: a fight started (an enemy after us - one is enough, the game waits
// for two - or a round on here for someone's combat) and the music hasn't followed, or it ended and the music we turned
// on is still playing, the music controller is asked now (its user event 1, its own check). (The MSL version's
// scr_mp_music_step.) And leaving a dungeon: its music asked to stop again once the room change is done, its pending
// area cues dropped (RefreshAfterDungeon, on Rooms.OnEntered).
public sealed class BattleMusic
{
    private const int Every = 30;
    private readonly ModContext _context;
    private readonly Func<bool> _inSharedWorld;
    private readonly Func<bool> _roundsInCombat;
    private int _frame;
    // (Whether we last said it's a fight: the music turned on for it is turned off only by us.)
    private bool _forced;
    // (Whether the room just left was a dungeon floor (its controller standing, or a floor counted): the room
    // entered next being the surface, the dungeon's music is asked to stop again - below.)
    private bool _leftDungeon;

    public BattleMusic(ModContext context, Func<bool> inSharedWorld, Func<bool> roundsInCombat)
    {
        _context = context;
        _inSharedWorld = inSharedWorld;
        _roundsInCombat = roundsInCombat;
        Rooms.OnLeaving(context, _ => _leftDungeon =
            Gm.InstanceExists(GameObjectId.o_dungeon_controller) || WorldMap.Floor > 0);
        Rooms.OnEntered(context, _ =>
        {
            if (!_leftDungeon)
                return;
            _leftDungeon = false;
            // (Still in a dungeon - the floor below, a floor started again: its music stands as it should. On the
            // surface (floor 0), the dungeon's is asked to stop once more, below.)
            if (!_inSharedWorld() || WorldMap.Floor > 0)
                return;
            RefreshAfterDungeon();
        });
    }

    // (Out of a dungeon, its music can play on under the area's: a turn running during the exit's fade - a follower's
    // round turn among them - spends the stop the stairs asked for (stop_music) before the room changed, and the
    // controller's next alarm starts the dungeon's music again; the surface's own room-start update then finds music
    // playing and starts none of its own (a village's cues aside, played beside it). Asked again now the room change
    // is done, with the stop an area change asks for - and its pending area cues (alarms 3 and 4: a village's, a
    // mysterious place's) dropped first, so nothing they were holding for the old area sounds here. The dungeon's
    // groups are stopped by that update (audio_group_stop_all in user event 4), its battle music with it.)
    private void RefreshAfterDungeon()
    {
        if (Instances.All(GameObjectId.o_music_controller).FirstOrDefault() is not { IsNone: false } music)
            return;
        music.Alarm[3] = -1;
        music.Alarm[4] = -1;
        music["stop_music"] = true;
        Game.CallBuiltinAs("event_user", music, music, 4);
        _forced = false;
        _context.Log("Out of a dungeon: the music controller asked again (stop), its pending area cues dropped - the dungeon's music was playing on under the area's");
    }

    public void Tick()
    {
        if (++_frame % Every != 0)
            return;
        if (!_inSharedWorld() || !Gm.InGame || !Gm.InstanceExists(GameObjectId.o_player)
            || Instances.All(GameObjectId.o_music_controller).FirstOrDefault() is not { IsNone: false } music)
        {
            _forced = false;
            return;
        }
        bool fight = Game.CallScript("scr_getAgredMobsCount", default, true).AsReal > 0 || _roundsInCombat();
        bool playing = music.Get("is_battle").AsBool;
        if (fight && !playing || !fight && playing && _forced && Game.CallScript("scr_getAgredMobsCount", default).AsReal == 0)
            Game.CallBuiltinAs("event_user", music, music, 1);
        _forced = fight;
    }
}
