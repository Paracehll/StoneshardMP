using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

[assembly: HookScript(nameof(Scripts.scr_actionsLogUpdate))]

namespace StoneshardMP.Features.Log;

// Shares the action-log lines made during one game frame with the other players in the
// same place. Hooks scr_actionsLogUpdate (the common funnel for formatted log lines),
// buffers what each frame makes, and flushes it at the end of the frame as one packet.
// Each line has one authoritative sender: capture is suppressed while a game replays or
// applies another game's actions, and while it shows lines another game sent, so nothing
// echoes or duplicates.
//
// Single-player is untouched: nothing is captured or sent unless a session is active and
// we're in a shared world.
public sealed class FrameLogSync
{
    private const int MaxSharedLogs = 24;

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly Func<bool> _showOtherPlayersLogs;
    // Capture is off while we replay/apply another game's actions, or show the lines it
    // sent - otherwise the line we're showing would be captured and sent back as an echo.
    private bool _suppressing;
    // One line per frame: everything scr_actionsLogUpdate hands us between two Ticks.
    private readonly List<string> _frameLogs = new();
    private int _frame;
    // The place this buffer is for; a new place starts it over.
    private string? _place;

    public FrameLogSync(ModContext context, Session session, Func<bool> inSharedWorld, Func<bool> showOtherPlayersLogs)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        _showOtherPlayersLogs = showOtherPlayersLogs;
        // Declared hookable at the top of this file.
        Scripts.scr_actionsLogUpdate.Before(context, Capture);
        _session.On<FrameLogPacket>(Receive);
    }

    // A scope that turns capture off for as long as it's alive. Used around remote-action
    // replays and around showing lines another game sent.
    public IDisposable SuppressCapture()
    {
        _suppressing = true;
        return new SuppressScope(this);
    }

    private sealed class SuppressScope : IDisposable
    {
        private readonly FrameLogSync _owner;
        public SuppressScope(FrameLogSync owner) => _owner = owner;
        public void Dispose() => _owner._suppressing = false;
    }

    // Whether capturing is currently suppressed (a replay, an apply, or a show is under way).
    public bool Suppressed => _suppressing;

    // Hooked before scr_actionsLogUpdate: keep the formatted line this frame made.
    private bool Capture(ScriptCall call)
    {
        if (_suppressing)
            return false;
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame)
            return false;
        string? place = OurPlayer.State()?.Place;
        if (place is null)
            return false;
        if (place != _place)
        {
            _place = place;
            _frameLogs.Clear();
        }
        string line = call.Args.Length > 0 ? call.Args[0].AsString : "";
        if (line.Length == 0 || _frameLogs.Contains(line))
            return false;
        if (_frameLogs.Count >= MaxSharedLogs)
            return false;
        _frameLogs.Add(line);
        return false;
    }

    // Each frame: send what the last frame captured, to everyone (recipients filter by
    // place themselves, as the other sync packets do).
    public void Tick()
    {
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame)
            return;
        string? place = OurPlayer.State()?.Place;
        if (place is null || place != _place)
        {
            _place = place;
            _frameLogs.Clear();
        }
        if (_frameLogs.Count == 0)
        {
            _frame++;
            return;
        }
        string logs = string.Join("\n", _frameLogs);
        _frameLogs.Clear();
        _session.Send(new FrameLogPacket(place, _frame, (byte)_session.Slot, logs));
        _frame++;
    }

    public void Clear()
    {
        _place = null;
        _frameLogs.Clear();
        _frame = 0;
    }

    public string DevSummary => $"frame {_frame}, buffered {_frameLogs.Count}, suppressing {_suppressing}";

    // The client's own replay may make a line of its own - usually the plain "attack" where the owner used a skill. Put a
    // marker in the log, throw away everything the replay added after it, then put the globals back: the real lines arrive
    // on a FrameLogPacket, and no [xN] or combining state is inherited from the discarded ones.
    public void ReplayWithoutLog(Action replay)
    {
        if (!Gm.InGame)
        {
            replay();
            return;
        }
        GmValue combine = Game.Global["actionsLogCombine"];
        GmValue last = Game.Global["actionsLogLast"];
        GmValue number = Game.Global["actionsLogLastNumber"];
        bool hadCombine = !combine.IsUndefined;
        if (hadCombine)
            Game.Global["actionsLogCombine"] = false;
        // (Each line the log takes also takes a slot in its animation queue - the game's "delay logs", on by
        // default. The lines thrown away below are deleted without the game's own bookkeeping, so the queue is
        // put back with the rest: left counting them, it runs past the list's start, and the log's draw reads
        // past it and errors indexing what isn't there.)
        Instance log = ActionLog();
        GmValue? queue = null;
        if (!log.IsNone && log.Exists)
        {
            GmValue read = log.Get("queue");
            if (!read.IsUndefined)
                queue = read;
        }
        int marker = -1;
        try
        {
            Game.CallScript("scr_actionsLogUpdate", default, "__stonemod_mp_replay_marker");
            marker = ActionLogMessages() is { } messages ? messages.Count - 1 : -1;
            replay();
        }
        finally
        {
            if (marker >= 0 && ActionLogMessages() is { } messages)
            {
                for (int i = messages.Count - 1; i > marker; i--)
                    Game.CallScript("scr_actionsLogDeleteMessage", default, i);
                if (marker < messages.Count)
                    Game.CallScript("scr_actionsLogDeleteMessage", default, marker);
            }
            if (queue is { } putBack && log.Exists)
                log["queue"] = putBack;
            if (hadCombine)
                Game.Global["actionsLogCombine"] = combine;
            if (!last.IsUndefined)
                Game.Global["actionsLogLast"] = last;
            if (!number.IsUndefined)
                Game.Global["actionsLogLastNumber"] = number;
        }
    }

    // The log (none: there is none).
    private static Instance ActionLog()
    {
        int obj = Gm.AssetGetIndex("o_actionsLog");
        return obj < 0 ? default : Instances.All(obj).FirstOrDefault();
    }

    private static DsList? ActionLogMessages()
    {
        Instance log = ActionLog();
        if (log.IsNone || !log.Exists)
            return null;
        DsList? messages = log.Get("messagesList").AsDsList;
        return messages is { Exists: true } ? messages : null;
    }

    // Another game's frame of lines, shown in our log as its lines. Capture is suppressed
    // for the showing so we don't capture and re-send what we're showing.
    private void Receive(RemotePlayer from, FrameLogPacket packet)
    {
        if (!Gm.InGame || !_inSharedWorld() || !_showOtherPlayersLogs())
            return;
        string? place = OurPlayer.State()?.Place;
        if (place is null || place != packet.Place)
            return;
        if (packet.Slot == _session.Slot)
            return;
        using (SuppressCapture())
        {
            foreach (string log in packet.Logs.Split('\n', StringSplitOptions.RemoveEmptyEntries)
                         .Take(MaxSharedLogs))
            {
                if (log.Length > 0)
                    Game.CallScript("scr_actionsLogUpdate", default, log);
            }
        }
    }
}
