using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Players;

// Swapping places with another player: "Swap" on their character's right-click menu, as the game offers it for a
// character in the way (scr_create_context_menu's case "Swap", run by o_context_button's Mouse_4). The game's own
// conditions, as far as a player's stand-in can meet them: it is neutral and on their cell already; ours are that
// they're here in our place, beside us (a tile away, as scr_tile_distance counts), alive, and not talking or trading.
// - Here the game's own swap runs our half alone: our player onto the cell they're on (scr_change_coordinat - the
//   grids, the forced stop, the tile's effects, the slide of it: the move the game's menu makes), and the turn it
//   costs where the floor counts turns (scr_allturn, the game's own condition). Their half is theirs to run:
//   SwapPacket tells them the cell we've just left, and their game puts them on it the same way. Their stand-in here
//   is nobody's to move - it's drawn from their state (PlayerManager), and walks over as their game moves them.
// - One world turn for the swap, as for any action: ours here (scr_allturn, where the floor counts turns), the
//   others' from the shared clock. Waiting in a round, the option never shows (InspectInRound leaves only Explore
//   on the menu).
public sealed class SwapSync
{
    private readonly ModContext _context;
    private readonly Session _session;
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;

    public SwapSync(ModContext context, Session session, PlayerManager players, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _players = players;
        _inSharedWorld = inSharedWorld;
        ContextMenus.OnOpen(context, menu =>
        {
            if (!_session.Connected || !_inSharedWorld() || !Gm.InGame
                || menu.Target.Get("object_index").AsInt != _players.ObjectIndex
                || menu.Target.Get("mp_slot") is not { Kind: GmKind.Real } slotValue
                || !menu.Target.Get("mp_summon").IsUndefined)          // a summon's stand-in, not a player's
                return;
            int slot = slotValue.AsInt;
            if (CanSwap(slot) is null)
                return;
            // (The text at Add time: the menu's own key for the entry is made of the text, so a SetText after
            // with the mod's own key found nothing, and the menu said the raw key - "mp_swap" - instead.)
            menu.Add(_context.Localization.Get("Swap Position"), _ => Swap(slot),
                hover: _context.Localization.Get("swap.hover", NameOf(slot)));
        });
        session.On<SwapPacket>(Receive);
    }

    // Whether a swap with them is on offer right now: they're here, beside us, alive, and not mid-talk.
    private (Instance Me, Cell Mine, Cell Theirs)? CanSwap(int slot)
    {
        Instance me = OurPlayer.Instance;
        if (me.IsNone || Rooms.IsChanging || OurPlayer.Place is not { } place)
            return null;
        if (_session.Players.FirstOrDefault(p => p.Slot == slot) is not { } them
            || them.State is not { } state || state.Place != place || state.Health <= 0)
            return null;
        if (_players.TalkingTo?.Invoke(slot) != null)
            return null;
        Cell mine = Units.CellOf(me), theirs = state.Cell;
        if (mine.DistanceTo(theirs) > 1)
            return null;
        return (me, mine, theirs);
    }

    // The click: our half of the game's swap, and theirs told.
    private void Swap(int slot)
    {
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || Rooms.IsChanging
            || CanSwap(slot) is not { } swap)
            return;
        var (me, mine, theirs) = swap;
        // (The game's o_context_button, case "Swap": onto the cell they're on, then the turn where turns are counted -
        // run as our player: scr_global_turn starts by asking scr_is_cutscene, which reads the running instance's
        // object_index, and with none the game stops. The game's own swap runs it from the menu's button, an
        // instance all the same.)
        Game.CallScript("scr_change_coordinat", me, theirs.Center.X, theirs.Center.Y);
        if (Game.Global["floor_counter"].AsInt > 0)
            Game.CallScript("scr_allturn", me);
        _session.Send(new SwapPacket(OurPlayer.Place ?? "", (short)mine.X, (short)mine.Y), slot);
        _context.Log($"Swapped places with {NameOf(slot)}");
    }

    // Their side of it: onto the cell they've just left - ours now. The turn the swap costs is theirs: their game
    // ran it (scr_allturn), and ours comes from the shared clock.
    private void Receive(RemotePlayer from, SwapPacket packet)
    {
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || Rooms.IsChanging)
            return;
        Instance me = OurPlayer.Instance;
        if (me.IsNone || OurPlayer.Place is not { } place || packet.Place != place)
            return;
        Cell mine = Units.CellOf(me), theirs = new(packet.CellX, packet.CellY);
        // (Both clicked at once: each is on the cell the other left already.)
        if (theirs == mine)
        {
            _context.Log($"{from.Name} swapped places with us - we're on the cell they left already");
            return;
        }
        // (Only free to be moved: the game's swap yanks a character out of a walk, but a player's walk is their own -
        // ours left to finish, the swap missed, and said so.)
        if (!Idle(me))
        {
            _context.Log($"{from.Name} swapped places with us - we were busy, and stayed put");
            return;
        }
        Game.CallScript("scr_change_coordinat", me, theirs.Center.X, theirs.Center.Y);
        _context.Log($"Swapped places with {from.Name}");
    }

    // Standing still: no path, not moving, on its cell, free to move (Follow's, for our own player here).
    private static bool Idle(Instance me)
        => me.Get("path").AsReal <= 0.5 && !me.Get("is_moving").AsBool && !me.Get("lock_movement").AsBool
            && me.Get("xx").AsReal == me.Get("x").AsReal && me.Get("yy").AsReal == me.Get("y").AsReal;

    private string NameOf(int slot) => _session.Players.FirstOrDefault(p => p.Slot == slot)?.Name ?? "them";
}
