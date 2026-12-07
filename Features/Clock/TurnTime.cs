using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

// A world turn's time (scr_timeUpdate(30), which scr_global_turn calls): hooked to share a turn's time out.
// (scr_global_turn itself isn't hooked - StoneForge hooks it for its own Turns.OnTurn, and a second claim of it
// was taken for granted here for a guard that the call's shape makes redundant: see Share.)
[assembly: HookScript(nameof(Scripts.scr_timeUpdate))]

namespace StoneshardMP.Features.Clock;

// Time shared out among the players: a world turn lets 30 seconds pass (scr_global_turn's scr_timeUpdate(30)), and every
// player's move is one (WorldClock) - so with more players the day went by that many times as fast. Each turn's time is
// 30 seconds over the number of players in the world now: with two, a move is 15 seconds; with three, 10. What's left
// of a second carries to the next turn (the game keeps whole seconds), so time still adds up exactly.
// The host's "Day length" rule stretches the day: its turns' time is 30 seconds over that too, so at 2 a turn is 15
// seconds before the sharing and a day (2880 turns of the game's own) takes twice as many moves. Changed in play, the
// rate just carries on from now - the clock doesn't jump.
// Not in a round (TurnRounds): there everyone acts and then the world takes one turn - the round's - which keeps its 30.
// Only a turn's own time: sleeping, travelling and the rest let their time pass as ever.
// A move somewhere else - by a player in another place - is only that time passing here (PassTurnTime): not a world
// turn where we are, whose units don't act for it (WorldClock).
public sealed class TurnTime
{
    private const double SecondsPerTurn = 30;

    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld, _inRound;
    // The day's length in turns over the game's own (the host's "Day length", ServerSettings): 2, a day of twice the
    // moves - each world turn's 30 seconds over it.
    private readonly Func<double> _dayLength;
    // The rate the day runs at, as last logged: the multiplier and the count it's shared by. A move of either is
    // the event - said once, so the log tells what the clock was told.
    private double _appliedLength;
    private int _appliedPlayers = -1;
    private readonly Action<string>? _log;
    // Whether the hook's liveness has been said (once: a line per turn would be a thousand a minute).
    private bool _probed;
    // The part of a second carried over.
    private double _carried;

    public TurnTime(ModContext context, Session session, Func<bool> inSharedWorld, Func<bool> inRound,
        Func<double> dayLength, Action<string>? log = null)
    {
        _session = session;
        _inSharedWorld = inSharedWorld;
        _inRound = inRound;
        _dayLength = dayLength;
        _log = log;
        Scripts.scr_timeUpdate.Before(context, call =>
        {
            if (!_probed)
            {
                _probed = true;
                _log?.Invoke($"The time hook is live (a call of {call.Args.Length} argument(s), first {call.Args[0].AsReal}).");
            }
            if (Share(call) is not { } seconds)
                return false;
            call.Args[0] = seconds;
            call.Result = Scripts.scr_timeUpdate.CallOriginal(call);
            return true;
        });
    }

    /// <summary>How many players are in the world: us, and everyone else in it (with a state: in the game, not making a
    /// character).</summary>
    public int Players => 1 + _session.Players.Count(p => p.State != null);

    public void Clear()
    {
        _carried = 0;
    }

    /// <summary>A move elsewhere: its share of a turn's time passes here, and nothing else - no world turn, no units' turns
    /// (scr_timeUpdate, as the turn's own would).</summary>
    public void PassTurnTime()
    {
        if (!_session.Connected || !_inSharedWorld())
            return;
        // (Run as our player, as the game's own turns run it: an hour or a day passing goes on into the clock's triggers,
        // some of which read the instance running them - with none, the runner crashed. No player - between rooms -: the
        // time waits, carried, for the next.)
        Instance player = OurPlayer.Instance;
        if (player.IsNone || !player.Exists)
        {
            _carried += SecondsPerTurn / Math.Max(1.0, _dayLength()) / Math.Max(1, Players);
            return;
        }
        double share = SecondsPerTurn / Math.Max(1.0, _dayLength()) / Math.Max(1, Players) + _carried;
        double whole = Math.Floor(share);
        _carried = share - whole;
        if (whole > 0)
            Game.CallScript("scr_timeUpdate", player, whole);
    }

    // A world turn's own time (its 30 seconds, nothing else) in a world shared with others or under a stretched day,
    // out of a round: its share, whole seconds; null to leave the call as it is. (The day's stretch holds on its own
    // too - a game of one, online or not - the sharing only where there are others to share with.)
    // The world turn is known by its call's shape, not by a flag of scr_global_turn's: the game's own code calls
    // scr_timeUpdate with the seconds first - 30, everything after left undefined (the script defaults it to zero) -
    // and only there (its other caller, a dialogue's time-set, passes its stretch second). So the shape says whose
    // time this is, whatever hooks live or don't.
    private double? Share(ScriptCall call)
    {
        if (call.Args.Length < 1 || call.Args[0].AsReal != SecondsPerTurn || _inRound())
            return null;
        bool shared = _session.Connected && _inSharedWorld();
        double dayLength = Math.Max(1.0, _dayLength());
        if (!shared && dayLength == 1)
            return null;
        int sharing = shared ? Players : 1;
        if (dayLength != _appliedLength || sharing != _appliedPlayers)
        {
            _appliedLength = dayLength;
            _appliedPlayers = sharing;
            // (Every player's move is one of the day's turns, the time shared by the party: the day takes
            // 2880 of the game's turns over the multiplier from each of them.)
            _log?.Invoke($"The day's time: a turn {SecondsPerTurn:0}s over {dayLength:0.0#}, shared by {sharing} - {2880 * dayLength * sharing:0} turns of a day in all, {2880 * dayLength:0} of them a player's own.");
        }
        double share = SecondsPerTurn / dayLength / sharing + _carried;
        double whole = Math.Floor(share);
        _carried = share - whole;
        return whole;
    }
}
