using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Traps;

// The wilds' viper traps - o_snake_trap, left by the generation (scr_nature_snake_spawn): stepped on (or spotted),
// one lets a viper out and is gone. The trap stands in every game - a place is built alike everywhere - but each
// game's sprang on its own player and let its own viper out: every player set the same trap off once, and the vipers
// were in the springing game alone (the area roster took them for units the owner didn't have). The trap is the
// place owner's now, as the road ambush is (AmbushSync): a follower's spring asks the owner to let the viper out -
// the owner's unit, streamed back with the rest - and every game takes its copy of the trap out, the springing one's
// at once and the others' as the word reaches them; the owner's own spring lets its viper out as the game does.
public sealed class SnakeTrapSync
{
    // (The trap's cell: a trap goes by where it stands, as TrapSync's keys do.)
    private const double Tile = 26;

    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    // The traps sprung here, by key: the ledger, so a trap the owner has let out is never let out twice (a second
    // player's spring of the same trap, the word of the first still on its way); and those still to be taken out -
    // the springing one's at once, the others' when the word comes. A trap off screen (culled) can't be written to,
    // so it waits there till it comes back.
    private readonly HashSet<string> _sprung = new();
    private readonly HashSet<string> _pending = new();
    private string? _place;
    private int _asked, _letOut, _takenOut;

    public SnakeTrapSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld)
    {
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        session.On<SnakeTrapSprungPacket>(Receive);
        // (The spring itself: the viper let out, the trap destroyed.)
        context.OnCode("gml_Object_o_snake_trap_Other_13", before: (trap, _) => Spring(trap));
    }

    /// <summary>Dev tools: a line on where it's got to.</summary>
    public string DevSummary => $"viper traps asked {_asked}, let out {_letOut}, taken out {_takenOut}";

    public void Clear()
    {
        _place = null;
        _sprung.Clear();
        _pending.Clear();
    }

    private bool Ready => _session.Connected && _inSharedWorld() && Gm.InGame && !Rooms.IsChanging
        && _ownership.Place != null && _ownership.Place == OurPlayer.State()?.Place;

    // A trap sprung in our game - our player on it, or the trap spotted: a follower's is the owner's to let out (the
    // game's own spring skipped here), the owner's is the game's, the others told to take theirs out.
    private bool Spring(Instance trap)
    {
        if (!Ready || trap.IsNone || !trap.Exists)
            return false;
        string place = _ownership.Place!;
        Enter(place);
        string key = KeyOf(trap);
        if (_ownership.Role == AreaRole.Follower)
        {
            // (Left harmless here meanwhile: the game's spring, skipped, is where it would have gone.)
            trap["is_disarm"] = true;
            _sprung.Add(key);
            _pending.Add(key);
            _session.Send(new SnakeTrapSprungPacket(place, trap.Get("x").AsReal, trap.Get("y").AsReal),
                _ownership.Owner);
            _asked++;
            // (The game's spring stops the player it takes - the parent event's - and ends with the floor's cursor
            // free again: skipped with it, they're done here as the game would have done them.)
            if (IsPlayer(Instance.Of(trap.Get("target"))))
                Game.CallScript("scr_stop_player", default);
            if (Instances.All(GameObjectId.o_floor_target).FirstOrDefault() is { IsNone: false } floor)
                floor["can_move"] = true;
            return true;
        }
        if (_ownership.Role == AreaRole.Owner)
        {
            _sprung.Add(key);
            _session.Send(new SnakeTrapSprungPacket(place, trap.Get("x").AsReal, trap.Get("y").AsReal));
        }
        return false;
    }

    private void Receive(RemotePlayer from, SnakeTrapSprungPacket packet)
    {
        if (!Ready || packet.Place != _ownership.Place)
            return;
        if (_ownership.Role == AreaRole.Owner)
        {
            // (A follower's spring: the viper let out here, as the game's own spring would have - the trap they
            // stood on may be off our screen, so it isn't the one it's let out from - and the others told to take
            // their traps out. One already sprung here isn't let out twice.)
            if (!_ownership.Others.Contains(from.Slot))
                return;
            Enter(packet.Place);
            string key = KeyOf(packet.X, packet.Y);
            if (!_sprung.Add(key))
                return;
            _pending.Add(key);
            TakeOutFound();
            LetOut(packet.X, packet.Y);
            _session.Send(packet);
            return;
        }
        if (_ownership.Role == AreaRole.Follower && from.Slot == _ownership.Owner)
        {
            Enter(packet.Place);
            string key = KeyOf(packet.X, packet.Y);
            _sprung.Add(key);
            _pending.Add(key);
            TakeOutFound();
        }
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
        if (_pending.Count > 0 && !Rooms.IsChanging)
            TakeOutFound();
    }

    // The place those are for: a new place starts them over (the traps of the last one are gone).
    private void Enter(string place)
    {
        if (_place == place)
            return;
        _place = place;
        _sprung.Clear();
        _pending.Clear();
    }

    // The sprung traps here taken out, as the game's own spring takes one out (its Destroy event - the marks grid
    // cleared): one off screen (culled) can't be written to, so it waits for when it comes back; one no longer here
    // at all is let go.
    private void TakeOutFound()
    {
        var found = new HashSet<string>();
        foreach (Instance trap in Instances.All(GameObjectId.o_snake_trap, includeCulled: true).ToList())
        {
            string key = KeyOf(trap);
            if (!_pending.Contains(key))
                continue;
            found.Add(key);
            if (trap.IsCulled)
                continue;
            trap.Destroy();
            _pending.Remove(key);
            _takenOut++;
        }
        _pending.RemoveWhere(key => !found.Contains(key));
    }

    // The game's own spring (o_snake_trap's user event 3): the viper let out on the first cell of the 3x3 around the
    // trap that takes one, the trap's cell at its centre (scr_round_cell, scr_enemy_create).
    private void LetOut(double x, double y)
    {
        for (int i = -1; i <= 1; i++)
            for (int j = -1; j <= 1; j++)
            {
                double xx = Game.CallScript("scr_round_cell", default, x + i * Tile).AsReal + Tile / 2;
                double yy = Game.CallScript("scr_round_cell", default, y + j * Tile).AsReal + Tile / 2;
                if (Instance.Of(Game.CallScript("scr_enemy_create", default, xx, yy,
                        (int)GameObjectId.o_snake)) is not { IsNone: false } snake || !snake.Exists)
                    continue;
                // (Its cell blocked for a unit here too (UnitGrids): scr_enemy_create puts it in the
                // position grid only, until its first step.)
                UnitGrids.Register(snake);
                _letOut++;
                return;
            }
    }

    private static string KeyOf(Instance trap) => KeyOf(trap.Get("x").AsReal, trap.Get("y").AsReal);

    private static string KeyOf(double x, double y)
        => $"{(int)Math.Floor(x / Tile)}_{(int)Math.Floor(y / Tile)}";

    private static bool IsPlayer(Instance unit)
    {
        if (unit.IsNone || !unit.Exists)
            return false;
        int obj = unit.Get("object_index").AsInt;
        return obj == (int)GameObjectId.o_player || Gm.ObjectIsAncestor(obj, (int)GameObjectId.o_player);
    }
}
