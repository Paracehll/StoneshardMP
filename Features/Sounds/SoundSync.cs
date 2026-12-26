using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Combat;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

// Sounds where players are together. The game plays a sound in the game that made it - a shout, a shot, a spell -
// and the others' games, where that player is only a stand-in, heard nothing. Now what our player, our summon or
// what one of them owns (a projectile, a skill: CombatSync.IsOursDeep) makes is sent with where it was made, and
// played in the others' games from there, as the game's scr_audio_play_at hears it. The same goes the other way
// when the owner's unit attacks us: our game replays the attack (CombatSync), and its sounds are the attack's -
// the owner's own attack was skipped, so it heard none of them - those are forwarded as they're made.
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
    // Inside a replay of the owner's unit's attack on us (CombatSync.ReceiveAttack): every sound the replay makes is
    // the attack's, and the owner's game skipped its own attack - send them all, ours to hear and theirs to hear too.
    private bool _forwarding;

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
        // The Examine Surroundings skill (o_trap_search): its alarm plays snd_skill_search with a plain
        // audio_play_sound - nothing scr_audio_play_at would hear - and its searching sweep (o_search_effect) is
        // EffectManager's to stream. The alarm runs in the examiner's game alone: the sound goes out from it, to be
        // heard in the others' games from where the examiner stood. Before the alarm runs, not after: its last act
        // is the search object's own destroy, and an after-hook found only the gone shell of it - no sound ever
        // went out.
        context.OnCode("gml_Object_o_trap_search_Alarm_0", before: (search, _) =>
        {
            Examined(search);
            return false;                        // (the alarm runs as ever: the sound here, the sweep, the destroy)
        });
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
        _forwarding = false;
    }

    // A scope that sends every positional sound made while it's alive, ours or not, with where it was made.
    // Used around the replay of the owner's unit's attack on us: the owner's game skipped its own attack, so it
    // heard none of the sounds the attack would have made.
    public IDisposable ForwardReplay()
    {
        _forwarding = true;
        return new ForwardScope(this);
    }

    private sealed class ForwardScope : IDisposable
    {
        private readonly SoundSync _owner;
        public ForwardScope(SoundSync owner) => _owner = owner;
        public void Dispose() => _owner._forwarding = false;
    }

    // A positional sound was made in our game: ours to send, if it was our player's, our summon's or theirs - or,
    // inside a replay of the owner's unit's attack on us, any of the attack's sounds: the owner's game skipped its
    // own attack, so the attack's sounds are made here and nowhere else. Sent with where it was made.
    private void PlayedAt(ScriptCall call)
    {
        if (!_session.Connected || !_inSharedWorld() || call.Args.Length < 1
            || call.Args[0] is not { Kind: GmKind.Real } sound || sound.AsInt < 0
            || (!_forwarding && !CombatSync.IsOursDeep(call.Self)))
            return;
        (float x, float y) = Where(call.Self);
        _session.Send(new SoundPacket(sound.AsInt, Play, x, y));
    }

    // Where a sound was made: its maker's place, as scr_audio_play_at plays it from. (Kept first, as IsOursDeep: a
    // script's self can be a handle that isn't an instance - read as one, the engine's variable accessor takes the
    // game down; kept, it's none, and none is made from nowhere.)
    private static (float X, float Y) Where(Instance thing)
        => Handles.Kept(thing) is { IsNone: false, Exists: true } maker
            ? ((float)maker.Get("x").AsReal, (float)maker.Get("y").AsReal)
            : (0, 0);

    // A sound was picked from a list for the caller: ours to send if the caller is ours (the shout's "hey").
    private void Rolled(ScriptCall call)
    {
        if (!_session.Connected || !_inSharedWorld()
            || call.Result is not { Kind: GmKind.Real } sound || sound.AsInt < 0
            || !CombatSync.IsOursDeep(call.Self))
            return;
        (float x, float y) = Where(call.Self);
        _session.Send(new SoundPacket(sound.AsInt, Play, x, y));
    }

    // The examine's alarm ran - in the examiner's game, where alone the skill is made (it has no owner to ask
    // whose it was): its sound goes out, played in the others' games from where the examiner stood.
    private void Examined(Instance search)
    {
        if (!_session.Connected || !_inSharedWorld() || search.IsNone || !search.Exists)
            return;
        int sound = Gm.AssetGetIndex("snd_skill_search");
        if (sound < 0)
            return;
        (float x, float y) = Where(search);
        _session.Send(new SoundPacket(sound, Play, x, y));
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
        (float x, float y) = Where(target);
        _session.Send(new SoundPacket(sound, Loop, x, y));
    }

    // The aim ended in our game (the buff's alarm 2): end the loop on the others' stand-ins.
    private void AimEnded(Instance buff)
    {
        if (buff.IsNone || !CombatSync.IsOursDeep(buff.Get("owner")))
            return;
        if (_aimLoop != 0 && _session.Connected && _inSharedWorld())
            _session.Send(new SoundPacket(_aimLoop, Stop, 0, 0));
        _aimLoop = 0;
    }

    private void Receive(RemotePlayer from, SoundPacket packet)
    {
        if (!_inSharedWorld() || !Gm.InGame || packet.Sound < 0
            || _players.UnitOf(from.Slot) is not { IsNone: false }
            || !Game.CallBuiltin("audio_exists", packet.Sound).AsBool)
            return;
        // (From where the sender's game played it: the maker's place, not the stand-in's now.)
        double x = packet.X, y = packet.Y;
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
