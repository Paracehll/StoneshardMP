using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.Threading;

namespace StoneshardMP.Net.Worker;

// The mod's one worker thread (its precedent: Net\Steam\SteamTunnel's), for the pure-CPU half of what a sync
// feature sends: building a packet's wire body - JSON document, gzip, packet layout (LootBuildJob.Build) -
// off the game's thread, which StoneForge binds to the game (every read of the world's state - GroundItems,
// Instances, DsMaps - happens on it, and so does every send). The game's thread captures state into a job
// (pure data), the worker builds the body, and the game's thread applies the result (folds it into its tables,
// sends it) - at most one job of a feature outstanding at a time, so its tables are only ever touched where
// they're read.
//
// One lock guards both queues, bounded: a backlog means the worker is behind or gone, and enqueueing past
// the bound is refused - the caller's level-triggered pass tries again next time. The worker never touches
// the game, the profiler, or the log (their state isn't its to touch): a job that fails comes back Failed
// with why, for the caller to log where it applies results.
public sealed class ItemWorker
{
    // (A backlog this long means something is very wrong - one job at a time per feature - so it's refused
    // rather than grown.)
    private const int MaxPending = 128;

    private readonly object _lock = new();
    private readonly Queue<LootBuildJob> _pending = new();
    private readonly Queue<LootBuildResult> _done = new();
    private readonly Thread _thread;
    private bool _running = true;

    // Dev tools (Summary): what's gone through. All of them under the lock - the worker writes the last two,
    // the game's thread the first two.
    private long _enqueued, _completed, _failed, _dropped;
    private double _lastMs;

    public ItemWorker()
    {
        _thread = new Thread(Run) { IsBackground = true, Name = "StoneshardMP item worker" };
        _thread.Start();
    }

    /// <summary>Hands a job to the worker. False when it was refused - not running, or the backlog at its
    /// bound: the caller's pass is skipped, and its level-triggered tables try again next time.</summary>
    public bool Enqueue(LootBuildJob job)
    {
        lock (_lock)
        {
            if (!_running || _pending.Count >= MaxPending)
            {
                _dropped++;
                return false;
            }
            _pending.Enqueue(job);
            _enqueued++;
            Monitor.Pulse(_lock);
        }
        return true;
    }

    /// <summary>Builds a job right here, on the caller's thread - the "item worker" setting off, the
    /// deterministic, older way: what the worker would build, the caller builds.</summary>
    public LootBuildResult RunInline(LootBuildJob job) => job.Build();

    /// <summary>Every result the worker has finished with, in the order it finished them, applied one by one
    /// (the caller's - on the game's thread). Fast when there's none.</summary>
    public void Drain(Action<LootBuildResult> apply)
    {
        while (true)
        {
            LootBuildResult result;
            lock (_lock)
            {
                if (_done.Count == 0)
                    return;
                result = _done.Dequeue();
            }
            apply(result);
        }
    }

    /// <summary>Switched off (the mod unloading): waiting jobs and unfinished results go, and it waits for
    /// the worker to let go (it finishes the job in hand first - a build takes milliseconds), up to half a
    /// second.</summary>
    public void Stop()
    {
        lock (_lock)
        {
            _running = false;
            _pending.Clear();
            _done.Clear();
            Monitor.PulseAll(_lock);
        }
        if (Thread.CurrentThread != _thread)
            _thread.Join(500);
    }

    /// <summary>Dev tools: what's gone through.</summary>
    public string Summary
    {
        get
        {
            lock (_lock)
                return $"queued {_enqueued}, built {_completed}, failed {_failed}, refused {_dropped}, "
                    + $"last {_lastMs.ToString("0.0", CultureInfo.InvariantCulture)} ms, waiting {_done.Count}";
        }
    }

    private void Run()
    {
        while (true)
        {
            LootBuildJob job;
            lock (_lock)
            {
                while (_running && _pending.Count == 0)
                    Monitor.Wait(_lock);
                if (!_running)
                    return;
                job = _pending.Dequeue();
            }
            // (Never the game, never the profiler or the log from here: only the job's pure data and the
            // build itself.)
            long start = Stopwatch.GetTimestamp();
            LootBuildResult result = job.Build();
            double ms = Stopwatch.GetElapsedTime(start).TotalMilliseconds;
            lock (_lock)
            {
                if (!_running)
                    return;
                _done.Enqueue(result);
                if (result.Failed)
                    _failed++;
                else
                    _completed++;
                _lastMs = ms;
            }
        }
    }
}
