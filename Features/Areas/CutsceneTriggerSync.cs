using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Areas;

// The story battles' cutscene triggers - o_cutscene_start_trigger (the manticore's cave, the troll's tower, the
// corrupted church): at a turn's end with the player in its circle (scr_global_turn_end calls its user event 0),
// it stops the player, walks them to the cutscene's place (cutscenre_player_pathstart) - teleported there by
// o_cutscene_teleporter when the way isn't walkable - and runs its script (the cave door shutting, the boss's
// intro). The trigger stands in every game - a place is built alike everywhere - but each game fired it on its
// own player: every player who walked in was force-moved there in turn, the intro replaying for each. The
// trigger is one for the place now, as the road ambush is (AmbushSync): only the first player to walk in is
// moved - their game's event runs as the game lets it - and every later one's game skips its own, the trigger
// spent as the game leaves it (is_execute) while they walk in under their own power. The place owner's ledger
// is the word of it: a follower's firing is told to the owner, who marks it and tells everyone there; the
// owner's own (and an alone player's, while nobody here runs the place) is told at once. Whoever's here tells
// theirs again when somebody arrives (TrapSync's pattern), so a player coming in after the trigger fired
// doesn't fire it fresh. Two players walking in at the same breath can still both be moved - each fired before
// the other's word arrived - but a later entrant never is.
public sealed class CutsceneTriggerSync
{
    // (A trigger goes by where it stands, as the snake traps do: its cell.)
    private const double Tile = 26;

    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    // The triggers already fired here, by cell, and where each stands (the word for them goes by position).
    private readonly Dictionary<string, (double X, double Y)> _fired = new();
    private string? _place;
    private string _others = "";
    private int _moved, _held, _told;

    public CutsceneTriggerSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld)
    {
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        session.On<CutsceneTriggerPacket>(Receive);
        context.OnCode("gml_Object_o_cutscene_start_trigger_Other_10", before: (trigger, _) => Fired(trigger));
    }

    /// <summary>Dev tools: a line on where it's got to.</summary>
    public string DevSummary => $"cutscene triggers: first player moved {_moved}, later entrants held {_held}, told {_told}";

    public void Clear()
    {
        _place = null;
        _others = "";
        _fired.Clear();
    }

    private bool Ready => _session.Connected && _inSharedWorld() && Gm.InGame && !Rooms.IsChanging
        && _ownership.Place != null && _ownership.Place == OurPlayer.State()?.Place;

    // The trigger stepping off in our game (its user event 0, our player in its circle): first here, it runs as
    // the game lets it - the walk, the teleport, the script - and is told on; already told of here, ours is
    // skipped and the trigger spent as the game's own firing leaves it, so no later turn in range asks again.
    private bool Fired(Instance trigger)
    {
        if (!Ready || trigger.IsNone || !trigger.Exists)
            return false;
        // (The game's own guards first: not yet armed (its alarm 1), or spent in this game already - either way
        // its event does nothing, and neither do we.)
        if (trigger.Alarm[1] > 0 || trigger.Get("is_execute").AsBool)
            return false;
        string place = _ownership.Place!;
        Enter(place);
        double x = trigger.Get("x").AsReal, y = trigger.Get("y").AsReal;
        if (_fired.ContainsKey(KeyOf(x, y)))
        {
            trigger["is_execute"] = true;
            _held++;
            return true;
        }
        _fired[KeyOf(x, y)] = (x, y);
        _moved++;
        var packet = new CutsceneTriggerPacket(place, x, y);
        if (_ownership.Role == AreaRole.Follower)
            _session.Send(packet, _ownership.Owner);
        else
        {
            _session.Send(packet);
            _told++;
        }
        return false;
    }

    // A trigger fired in another game: the owner's word (its mark, told to everyone) or, to the owner, a
    // follower's firing to mark and tell on. Marked here, our own copy never fires - its player walks in as
    // they please. The owner's own firing is the one word; a follower's reaches the others only through it.
    private void Receive(RemotePlayer from, CutsceneTriggerPacket packet)
    {
        if (!Ready || packet.Place != _ownership.Place)
            return;
        Enter(packet.Place);
        string key = KeyOf(packet.X, packet.Y);
        if (_ownership.Role == AreaRole.Owner)
        {
            if (!_ownership.Others.Contains(from.Slot) || !_fired.TryAdd(key, (packet.X, packet.Y)))
                return;
            _session.Send(packet);
            _told++;
            return;
        }
        if (_ownership.Role == AreaRole.Follower && from.Slot != _ownership.Owner)
            return;
        _fired.TryAdd(key, (packet.X, packet.Y));
    }

    public void Tick()
    {
        string? place = OurPlayer.State()?.Place;
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || place == null)
        {
            Clear();
            return;
        }
        Enter(place);
        // (Somebody arrived or left: ours told again, so a player coming in after a firing hears of it - the
        // trigger in their game is a fresh one, and would fire it on them otherwise.)
        string others = string.Join(",", _session.Players
            .Where(p => p.State?.Place == place).Select(p => p.Slot).OrderBy(s => s));
        if (others == _others)
            return;
        _others = others;
        if (others.Length == 0)
            return;
        foreach (var (x, y) in _fired.Values)
            _session.Send(new CutsceneTriggerPacket(place, x, y),
                _ownership.Role == AreaRole.Follower ? _ownership.Owner : Session.Everyone);
    }

    // The place those are for: a new place starts them over (its triggers are fresh ones there).
    private void Enter(string place)
    {
        if (_place == place)
            return;
        _place = place;
        _others = "";
        _fired.Clear();
    }

    private static string KeyOf(double x, double y)
        => $"{(int)Math.Floor(x / Tile)}_{(int)Math.Floor(y / Tile)}";
}
