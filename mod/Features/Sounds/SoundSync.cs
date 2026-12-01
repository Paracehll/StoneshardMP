using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Combat;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

// Sounds where players are together. The game plays a sound in the game that made it - a shout, a shot, a spell -
// and the others' games, where that player is only a stand-in, heard nothing. Now what our player, our summon or
// what one of them owns (a projectile, a skill: CombatSync.IsOursDeep) makes is sent, and played in the others'
// games from the sender's stand-in, as the game's scr_audio_play_at hears it from where it is.
[assembly: HookScript(nameof(Scripts.scr_audio_play_at))]
[assembly: HookScript(nameof(Scripts.scr_random_snd_list))]

namespace StoneshardMP.Features.Sounds;

public sealed class SoundSync
{
    // SoundPacket.Mode: played once, a loop started (a bow drawn), a loop stopped (the shot let go).
    private const byte Play = 0, Loop = 1, Stop = 2;
    // The aim loop's sounds by weapon: a sling draws differently from a bow (stopped in o_b_taking_aim's alarm 2).
    private const string BowAim = "snd_skill_ranged_bow_aim";
    private const string SlingAim = "snd_skill_ranged_sling_aim";

    private readonly Session _session;
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;
    // The aim loop sent for our own player (0: none), to stop it when the shot is let go.
    private int _aimLoop;
    // A sender's loop as we play it here: their slot -> the sound instance, to stop that one, not every one of the asset.
    private readonly Dictionary<int, int> _loops = new();

    public SoundSync(ModContext context, Session session, PlayerManager players, Func<bool> inSharedWorld)
    {
        _session = session;
        _players = players;
        _inSharedWorld = inSharedWorld;
        session.On<SoundPacket>(Receive);
        session.PlayerLeft += left => Forget(left.Slot);
        // A positional sound made by ours - a shot's release from the o_arrow (scr_throw), the bow's let-go from the
        // aiming buff's owner: heard here, sent to be heard there.
        Scripts.scr_audio_play_at.After(context, PlayedAt);
        // A sound picked for our player from a list - the shout's "hey" (o_shout, with (o_player)): the pick is the
        // result, played here by audio_play_sound, sent to be played there.
        Scripts.scr_random_snd_list.After(context, Rolled);
        // A bow or sling drawn (the Taking Aim buff on our player): the loop starts in the game's animation events,
        // so the buff starting is what we see - the others get the loop from the stand-in.
        context.OnCode("gml_Object_o_b_taking_aim_Other_15", after: (buff, _) => AimStarted(buff));
        // The shot let go or the aim given up (the buff's alarm 2, which stops the loop in the game): stop it there too.
        context.OnCode("gml_Object_o_b_taking_aim_Alarm_2", after: (buff, _) => AimEnded(buff));
    }

    public void Tick()
    {
        if (!_session.Connected || !_inSharedWorld())
        {
            Clear();
            return;
        }
        // A player whose stand-in is gone (they left the place): their loop stops with it.
        foreach (int slot in _loops.Keys.ToArray())
            if (_players.UnitOf(slot).IsNone)
                Forget(slot);
    }

    public void Clear()
    {
        foreach (int slot in _loops.Keys.ToArray())
            Forget(slot);
        _loops.Clear();
        _aimLoop = 0;
    }

    // A positional sound was made in our game: ours to send, if it was our player's, our summon's or theirs.
    private void PlayedAt(ScriptCall call)
    {
        if (!_session.Connected || !_inSharedWorld() || call.Args.Length < 1
            || call.Args[0] is not { Kind: GmKind.Real } sound || sound.AsInt < 0
            || !CombatSync.IsOursDeep(call.Self))
            return;
        _session.Send(new SoundPacket(sound.AsInt, Play));
    }

    // A sound was picked from a list for the caller: ours to send if the caller is ours (the shout's "hey").
    private void Rolled(ScriptCall call)
    {
        if (!_session.Connected || !_inSharedWorld()
            || call.Result is not { Kind: GmKind.Real } sound || sound.AsInt < 0
            || !CombatSync.IsOursDeep(call.Self))
            return;
        _session.Send(new SoundPacket(sound.AsInt, Play));
    }

    // The Taking Aim buff went on our player: start the draw loop on the others' stand-ins.
    private void AimStarted(Instance buff)
    {
        if (!_session.Connected || !_inSharedWorld() || buff.IsNone || !buff.Exists)
            return;
        Instance target = Handles.Owner(buff.Get("target"));
        if (target.IsNone || !target.Exists || !CombatSync.IsOursDeep(target))
            return;
        // A crossbow is already loaded: no draw loop to hear.
        if (target.Get("isCrossbowman").AsBool)
            return;
        int sound = Gm.AssetGetIndex(target.Get("isSlingman").AsBool ? SlingAim : BowAim);
        if (sound < 0)
            return;
        _aimLoop = sound;
        _session.Send(new SoundPacket(sound, Loop));
    }

    // The aim ended in our game (the buff's alarm 2): end the loop on the others' stand-ins.
    private void AimEnded(Instance buff)
    {
        if (buff.IsNone || !CombatSync.IsOursDeep(buff.Get("owner")))
            return;
        if (_aimLoop != 0 && _session.Connected && _inSharedWorld())
            _session.Send(new SoundPacket(_aimLoop, Stop));
        _aimLoop = 0;
    }

    private void Receive(RemotePlayer from, SoundPacket packet)
    {
        if (!_inSharedWorld() || !Gm.InGame || packet.Sound < 0
            || _players.UnitOf(from.Slot) is not { IsNone: false } player
            || !Game.CallBuiltin("audio_exists", packet.Sound).AsBool)
            return;
        double x = player.Get("x").AsReal, y = player.Get("y").AsReal;
        switch (packet.Mode)
        {
            case Play:
                // (The game's scr_audio_play_at: heard from where it is.)
                Game.CallBuiltin("audio_play_sound_at", packet.Sound, x, y, 0, 52, 390, 1, false, 4);
                break;
            case Loop:
                Forget(from.Slot);
                _loops[from.Slot] = Game.CallBuiltin("audio_play_sound_at", packet.Sound, x, y, 0, 26, 312, 1, true, 4).AsInt;
                break;
            case Stop:
                Forget(from.Slot);
                break;
        }
    }

    // Stop a sender's loop (they left, or their stand-in is gone from our place).
    private void Forget(int slot)
    {
        if (_loops.Remove(slot, out int playing))
            Game.CallBuiltin("audio_stop_sound", playing);
    }
}
