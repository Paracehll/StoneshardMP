using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

// Verren's cart taking its rider to a settlement (scr_move_to_settlement: the brewery to Brynn, on the caravan quest).
[assembly: HookScript(nameof(Scripts.scr_move_to_settlement))]

namespace StoneshardMP.Features.Caravan;

// Verren's cart rides for everyone within reach, as a coachman's paid ride does (CartRide): whoever takes it tells
// the others it began (CartTravelPacket: from where they stand), and the players around them - within CartRide.Reach
// tiles of them, in the same place - ride along in the dark, as another's sleep takes the room ("X is taking
// Verren's cart..."), till the ride is under way (CartTravelEndPacket) and they make the same travel: the game's own
// fast travel by it to the same settlement (its time, the cart left at the other end, the quest step - all as their
// own), the price stays the rider's. (The story's world-map ride to Brynn is a carriage ride like the coachman's:
// CartRide, type 3 - the reach draws around whoever's talking to the cart here, as around the coachman.)
// The ride is instant where a coachman's takes a world-map animation, so its end can land while our own room change
// is still under way: the arrival waits in the dark for a free moment (a room change under way refuses a second one,
// and the travel with it - the client left where it stood), and takes it then.
public sealed class CartTravel
{
    // Verren's cart (o_verren_cart, and the one readied at settlements): the reach draws around whoever talks to it,
    // as around the coachman (PlayerManager's floating layer, from the talk they're in).
    internal static bool IsVerrenCart(Instance npc)
        => !npc.IsNone && npc.Exists && !npc.Get("id_name").IsUndefined
            && npc.Get("id_name").AsString is "verren_cart" or "verren_cart_prepare";

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly ModLocalization _texts;
    // (Riding along in the dark: whose ride we're under, and the place it leaves from.)
    private bool _riding;
    private RemotePlayer? _rider;
    private string? _from;
    // (The arrival heard while our own room change was under way: the settlement, till a free moment takes it.)
    private string? _pending;
    // (Making the ride as another's said: not said again.)
    private bool _replaying;

    public CartTravel(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        _texts = context.Localization;
        session.On<CartTravelPacket>(ReceiveStart);
        session.On<CartTravelEndPacket>(ReceiveEnd);
        // (Our ride has begun - a free one: when it makes for, and where we stand, to the others.)
        Scripts.scr_move_to_settlement.Before(context, Started);
        // (Our ride is under way: where it made for, to the others riding along in the dark.)
        Scripts.scr_move_to_settlement.After(context, Arrived);
    }

    private bool Ready => _session.Connected && _inSharedWorld();

    // (Free: no price given - o_confirm_panel, the game's default. A coachman's ride passes its price.)
    private static bool Free(ScriptCall call)
        => call.Args.Length < 2 || call.Args[1].IsUndefined
            || call.Args[1].Kind == GmKind.Real && call.Args[1].AsInt == (int)GameObjectId.o_confirm_panel;

    private static string? Settlement(ScriptCall call)
        => call.Args.Length > 0 && call.Args[0].Kind == GmKind.String ? call.Args[0].AsString : null;

    private bool Started(ScriptCall call)
    {
        if (!_replaying && Ready && Free(call) && Settlement(call) is { } settlement
            && OurPlayer.State() is { } state)
            _session.Send(new CartTravelPacket(state.Place, settlement, state.CellX, state.CellY));
        return false;
    }

    private void Arrived(ScriptCall call)
    {
        if (!_replaying && Ready && Free(call) && Settlement(call) is { } settlement)
            _session.Send(new CartTravelEndPacket(settlement));
    }

    // (A room change of our own under way - ours, or one already taking us somewhere: a travel begun now would be
    // refused by it, the game's changer turned away, and we'd stay where we stand.)
    private bool Busy() => !Gm.InGame || Rooms.IsChanging || Gm.InstanceExists(GameObjectId.o_smoothRoomChanger);

    // The ride under way for another, and the arrival heard mid-change of our own: taken when we're free and still
    // in the place it leaves from. The rider gone with their ride under way (a crash, a kick, the session) and no
    // arrival heard: out of the dark - the ride went with them.
    public void Tick()
    {
        if (_pending is { } settlement)
        {
            if (!_session.Connected)
            {
                _context.Log("The session's gone with the arrival held: out of the dark, staying where we stand");
                Clear();
            }
            else if (!Busy())
            {
                _pending = null;
                if (OurPlayer.Place == _from)
                    Travel(settlement);
                else
                {
                    _context.Log($"The cart ride to {settlement} arrived while we moved away: staying here");
                    EndRide();
                }
            }
            return;
        }
        if (!_riding || _session.Connected && _rider is RemotePlayer rider && _session.Players.Contains(rider))
            return;
        _context.Log("The cart ride's rider is gone: out of the dark, staying where we stand");
        EndRide();
    }

    private void ReceiveStart(RemotePlayer from, CartTravelPacket packet)
    {
        if (!Ready || !Gm.InGame || Rooms.IsChanging || _riding
            || OurPlayer.Place is not { } place || place != packet.From
            || OurPlayer.State() is not { } state
            || state.Cell.DistanceTo(new Cell(packet.RiderCellX, packet.RiderCellY)) > CartRide.Reach)
            return;
        _context.Log($"{from.Name} took Verren's cart to {packet.Settlement}: riding along in the dark");
        _riding = true;
        _rider = from;
        _from = packet.From;
        Blackout.Show(_texts.Get("cart.travel", from.Name));
    }

    // The ride is under way: out of the dark and onto the same travel - the game's own fast travel to the
    // settlement it made for, as our own. Our own room change under way: in the dark till it's free (Tick).
    private void ReceiveEnd(RemotePlayer from, CartTravelEndPacket packet)
    {
        if (!_riding || from != _rider)
            return;
        if (Busy())
        {
            _pending = packet.Settlement;
            _context.Log($"Verren's cart ride to {packet.Settlement} is under way while our room change is - it waits in the dark");
            return;
        }
        Travel(packet.Settlement);
    }

    private void Travel(string settlement)
    {
        string rider = _rider?.Name ?? "Another player";
        EndRide();
        _context.Log($"{rider} rode Verren's cart to {settlement}: riding along");
        _replaying = true;
        try { Game.CallScript("scr_move_to_settlement", default, settlement); }
        finally { _replaying = false; }
    }

    // (Out of the dark, whoever's ride it was. The session left behind: the same.)
    private void EndRide()
    {
        _riding = false;
        _rider = null;
        _from = null;
        Blackout.Hide();
    }

    public void Clear()
    {
        _pending = null;
        EndRide();
    }
}
