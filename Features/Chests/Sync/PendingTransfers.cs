using System.Collections.Generic;
using System.Diagnostics.CodeAnalysis;
using System.Linq;

namespace StoneshardMP.Features.Chests;

// A client can send several changes before receiving an answer. Each reply may
// undo only its own moves; only the latest reply releases the snapshot barrier.
internal sealed class PendingTransfers<T> where T : struct
{
    private const int AckMs = 5000;
    private long _sequence;
    private readonly Dictionary<long, Batch> _batches = new();
    private readonly Dictionary<string, (long Seq, long At)> _latest = new();

    internal sealed record Batch(string Key, bool Storage, bool Cooked, Dictionary<int, WindowSnapshot<T>.Change> Cells);

    public long Record(string key, bool storage, bool cooked, long now, List<WindowSnapshot<T>.Change> changes)
    {
        long seq = ++_sequence;
        _batches.Add(seq, new Batch(key, storage, cooked, changes.ToDictionary(change => change.Cell)));
        _latest[key] = (seq, now);
        return seq;
    }

    public bool Waiting(string key, long now) => _latest.TryGetValue(key, out var last) && now - last.At < AckMs;

    public bool Answer(string key, long seq, [NotNullWhen(true)] out Batch? batch)
    {
        if (!_batches.TryGetValue(seq, out batch) || batch.Key != key)
            return false;
        _batches.Remove(seq);
        if (_latest.TryGetValue(key, out var last) && last.Seq == seq)
            _latest.Remove(key);
        return true;
    }

    public void LeavePlace()
    {
        foreach (var (seq, batch) in _batches)
            if (!batch.Storage)
            {
                _batches.Remove(seq);
                _latest.Remove(batch.Key);
            }
    }

    public void Clear()
    {
        _batches.Clear();
        _latest.Clear();
        // Never reuse a sequence number after rejoining.
    }
}
