using System;
using StoneForge;
using StoneshardMP.Net;

// The loader of the caravan camp, where which prayer altar stands is decided (which caravan upgrades are open:
// scr_caravanUpgradeIsOpen), and the script it asks.
[assembly: HookScript(nameof(Scripts.scr_caravanUpgradeIsOpen))]

namespace StoneshardMP.Features.Caravan;

// The caravan's prayer altars - the shrine upgrades for the three races (ShrineHuman, ShrineElf, ShrineDwarf: the
// human's praying spot, the elf's meditation spot, the dwarf's offering spot) - kept alike, each player seeing their
// own race's:
// - The host keeps which of the three are built as three bits (bit 0 the human's, 1 the elf's, 2 the dwarf's), read
//   off the caravan's upgrades list - the caravan's state is the host's (CaravanSync) - and sends them as they change,
//   and to a client that asks for them.
// - A client asks the host for them (until the host's word comes), and keeps it.
// - The camp's loader includes one altar layer, the first open shrine in its own order (human before dwarf before
//   elf). With the host's word, each game answers those asks by race instead: our race's shrine is included if it's
//   built, whichever else is. So an elf at a camp whose first open shrine is the human's prays at the elf's altar, not
//   the human's; where our race's shrine isn't built, the game's own choice stands.
// Only the loader's asks are answered so: the rest of the game (the upgrade branch, its menu) reads the real state.
public sealed class ShrineSync
{
    // A bit for each shrine, in the order the state's bits are read: bit 0 the human's, 1 the elf's, 2 the dwarf's.
    private static readonly string[] Keys = { "ShrineHuman", "ShrineElf", "ShrineDwarf" };
    // (A client asks this often - in frames - until the host's word comes.)
    private const int Interval = 60;
    // (How long the camp's building counts as choosing: its loader's event, and no other. The after hook ends it;
    // this bounds it should the event end without one.)
    private const int ChoosingMs = 5000;

    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    // The host's word on the shrines built, a bit for each (Keys' order): the host keeps it as it changes, a client
    // keeps what it asked for. -1: not known yet.
    private int _mask = -1;
    private int _frame;
    // Till when the camp's loader is building (0: not).
    private long _choosingUntil;

    public ShrineSync(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _session = session;
        _inSharedWorld = inSharedWorld;
        session.On<ShrineRequestPacket>(ReceiveRequest);
        session.On<ShrineStatePacket>(ReceiveState);
        // (The camp being built: from here till the event's end, the shrines are answered by race.)
        context.OnCode("gml_Object_o_caravanLoader_Other_10",
            before: (_, _) => { _choosingUntil = Environment.TickCount64 + ChoosingMs; return false; },
            after: (_, _) => _choosingUntil = 0);
        Scripts.scr_caravanUpgradeIsOpen.Before(context, Choose);
    }

    public void Clear()
    {
        _mask = -1;
        _frame = 0;
        _choosingUntil = 0;
    }

    private bool Ready => _session.Connected && _inSharedWorld() && Gm.InGame;

    public void Tick()
    {
        if (!_session.Connected)
        {
            Clear();
            return;
        }
        // The host: the shrines built as the caravan's upgrades have them, kept and sent as they change.
        if (_session.Mode == Session.SessionMode.Host)
        {
            if (!Ready)
                return;
            int mask = Built();
            if (mask == _mask)
                return;
            _mask = mask;
            _session.Send(new ShrineStatePacket((byte)mask));
            return;
        }
        // A client: the host's word, asked for as soon as we're connected - even before we're in the world, so the
        // camp we come into already has it - until it comes (at once, then every Interval frames).
        if (_mask >= 0 || _frame++ % Interval != 0)
            return;
        _session.Send(new ShrineRequestPacket(), 0);
    }

    // Which of the shrines the caravan has built, a bit for each.
    private static int Built()
    {
        if (Game.Global["caravanUpgradesList"].AsDsList is not { Exists: true } upgrades)
            return 0;
        int mask = 0;
        for (int i = 0; i < upgrades.Count; i++)
        {
            int bit = upgrades[i].Kind == GmKind.String ? Array.IndexOf(Keys, upgrades[i].AsString) : -1;
            if (bit >= 0)
                mask |= 1 << bit;
        }
        return mask;
    }

    // Our race's shrine: the bit of the one we pray at (the human's with no race of the three, as the game's branch
    // has it).
    private static int RaceBit()
    {
        string race = Game.Global["characterDataMap"].AsDsMap is { Exists: true } data && data.Has("raceKey")
            ? data["raceKey"].AsString
            : "Human";
        return race switch
        {
            "Elf" => 1,
            "Dwarf" => 2,
            _ => 0,
        };
    }

    // The loader asking which caravan upgrade is open, while the camp is being built: the shrines answered by race -
    // ours as built if the host says so, the others as not, so ours is the one included.
    private bool Choose(ScriptCall call)
    {
        if (_mask < 0 || Environment.TickCount64 >= _choosingUntil || call.Args.Length < 1
            || call.Args[0].Kind != GmKind.String)
            return false;
        int bit = Array.IndexOf(Keys, call.Args[0].AsString);
        if (bit < 0)
            return false;
        int mine = RaceBit();
        if ((_mask & (1 << mine)) == 0)
            return false;
        call.Result = bit == mine;
        return true;
    }

    // A client asks for the host's word: answered with what the caravan has now (the mask kept is left to Tick, so a
    // change of it still goes on to everyone).
    private void ReceiveRequest(RemotePlayer from, ShrineRequestPacket packet)
    {
        if (_session.Mode != Session.SessionMode.Host || !Ready)
            return;
        _session.Send(new ShrineStatePacket((byte)Built()), from.Slot);
    }

    // The host's word - taken only from the host.
    private void ReceiveState(RemotePlayer from, ShrineStatePacket packet)
    {
        if (_session.Mode != Session.SessionMode.Client || from.Slot != 0)
            return;
        _mask = packet.Mask & 0b111;
        _frame = 0;
    }
}
