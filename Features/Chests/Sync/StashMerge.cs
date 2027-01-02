using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Nodes;
using static StoneshardMP.Features.Chests.SavedItem;

namespace StoneshardMP.Features.Chests;

// One host-side batch, shared by live windows and saved lists. Keep entry order and the
// identity of untouched items: the adapter uses that identity to preserve live game slots.
internal sealed class StashMerge
{
    internal sealed class Result
    {
        public readonly List<JsonArray> Entries = new();
        public readonly List<(int Cell, JsonArray Item)> Denied = new();
        public readonly List<(JsonArray Item, int Cell)> NoRoom = new();
        public readonly Dictionary<JsonArray, int> Moved = new(ReferenceEqualityComparer.Instance);
    }

    private readonly Result _result = new();
    private readonly Dictionary<int, int> _byCell = new();
    private readonly HashSet<int> _reserved = new();
    private readonly HashSet<JsonArray> _removed = new(ReferenceEqualityComparer.Instance);
    private List<JsonArray> Entries => _result.Entries;

    private StashMerge(IEnumerable<JsonArray> held)
    {
        Entries.AddRange(held);
        _byCell.EnsureCapacity(Entries.Count);
        for (int i = 0; i < Entries.Count; i++)
            if (Cell(Entries[i]) is int cell)
                _byCell.TryAdd(cell, i);
    }

    public static Result Apply(IEnumerable<JsonArray> held, JsonArray ops, bool strict = false)
    {
        var batch = new StashMerge(held);
        var left = new Dictionary<int, JsonArray>();
        var filled = new Dictionary<int, JsonArray>();
        Dictionary<int, int>? moves = null;
        foreach (JsonObject op in ops.OfType<JsonObject>())
        {
            int cell = op["c"]?.GetValue<int>() ?? -1;
            if (cell < 0)
                continue;
            if (op["w"] is JsonArray { Count: > 0 } was)
                left[cell] = was;
            if (op["j"] is JsonArray { Count: > 0 } put)
            {
                filled[cell] = put;
                if (op["m"] is JsonValue move && move.TryGetValue<int>(out int source) && source != cell)
                    (moves ??= new())[source] = cell;
            }
        }

        // Reserve agreed cells before looking for moved items. A cook must consume its
        // inputs even when another cook has already produced the same dish (strict).
        foreach (var (cell, put) in filled)
        {
            if (left.TryGetValue(cell, out var was) && (strict || SameKind(was, put) && Stack(was) != Stack(put)))
                continue;
            if (!batch._byCell.TryGetValue(cell, out int at) || !Same(batch.Entries[at], put))
                continue;
            batch._reserved.Add(at);
            left.Remove(cell);
            filled.Remove(cell);
        }
        foreach (var (cell, put) in filled)
        {
            if (!left.TryGetValue(cell, out var was) || !SameKind(was, put))
                continue;
            batch.ChangeStack(cell, was, put, strict);
            left.Remove(cell);
            filled.Remove(cell);
        }
        // Take before putting, including swaps. Defer compaction so every index stays
        // valid for the entire batch and each freed cell is immediately reusable.
        foreach (var (cell, was) in left)
        {
            int at = batch.Find(cell, was, exact: true);
            if (at < 0)
            {
                batch._result.Denied.Add((cell, was));
                // The sender moved this exact slot. If another player took it first,
                // the destination is not an independent deposit. The host snapshot
                // removes the stale copy; returning it to the sender would duplicate it.
                if (moves != null && moves.TryGetValue(cell, out int destination)
                    && filled.TryGetValue(destination, out var put) && Same(was, put))
                    filled.Remove(destination);
            }
            else
                batch.Remove(at);
        }
        foreach (var (cell, put) in filled)
            batch.Add(put, cell);
        if (batch._removed.Count != 0)
            batch.Entries.RemoveAll(batch._removed.Contains);
        return batch._result;
    }

    private int Find(int cell, JsonArray item, bool exact)
    {
        bool Matches(int i) => !_reserved.Contains(i) && !_removed.Contains(Entries[i])
            && (exact ? Same(Entries[i], item) : SameKind(Entries[i], item));

        if (_byCell.TryGetValue(cell, out int at) && Matches(at))
            return at;
        // Sorted or moved since the sender's snapshot: use the first match in save order.
        for (int i = 0; i < Entries.Count; i++)
            if (Matches(i))
                return i;
        return -1;
    }

    private void Remove(int at)
    {
        _removed.Add(Entries[at]);
        if (Cell(Entries[at]) is int cell)
            _byCell.Remove(cell);
    }

    private void ChangeStack(int cell, JsonArray was, JsonArray put, bool strict)
    {
        double delta = Stack(put) - Stack(was);
        if (delta > 0 && (!_byCell.TryGetValue(cell, out int here) || !SameKind(Entries[here], was)))
        {
            Add(put, cell, delta);
            return;
        }
        int at = Find(cell, was, exact: false);
        double remaining = at < 0 ? delta : Stack(Entries[at]) + delta;
        if (strict && delta < 0 && (at < 0 || remaining < 0))
        {
            _result.Denied.Add((cell, was));
            return;
        }
        if (at < 0 || delta == 0 && remaining != Stack(put))
            return;
        if (remaining <= 0 && delta < 0)
        {
            Remove(at);
            return;
        }
        int dest = Cell(Entries[at]) ?? cell;
        Entries[at] = Copy(put, dest, delta == 0 ? null : remaining);
        _byCell[dest] = at;
    }

    private void Add(JsonArray item, int cell, double? stack = null)
    {
        int free = cell;
        if (_byCell.ContainsKey(free))
        {
            int start = cell / CellsPerContainer * CellsPerContainer;
            int index = 0;
            while (index < CellsPerContainer && _byCell.ContainsKey(start + index))
                index++;
            if (index == CellsPerContainer)
            {
                _result.NoRoom.Add((Copy(item, cell, stack), cell));
                return;
            }
            free = start + index;
        }
        var copy = Copy(item, free, stack);
        if (free != cell)
            _result.Moved[copy] = cell;
        _byCell.Add(free, Entries.Count);
        Entries.Add(copy);
    }

    private static JsonArray Copy(JsonArray item, int cell, double? stack)
    {
        var copy = (JsonArray)item.DeepClone();
        if (copy.Count > 3 && Cell(copy) != cell)
        {
            copy[2] = cell / CellsPerContainer;
            copy[3] = cell % CellsPerContainer;
        }
        if (copy.Count > 6 && stack is double count)
            copy[6] = (int)Math.Ceiling(count);
        return copy;
    }
}
