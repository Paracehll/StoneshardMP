using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text;

namespace StoneshardMP.Features.Chests;

// One read of a live window. Slots are opaque handles used to undo a losing take.
// A slot can have an anchor before its save data is available: it still occupies the cell.
internal sealed class WindowSnapshot<T>(int capacity) where T : struct
{
    public readonly Dictionary<int, (string Json, T Slot)> Items = new(capacity);
    private HashSet<int>? _unreadable;
    public int LiveCount { get; private set; }
    public bool Complete => Items.Count == LiveCount;
    public bool Occupied(int cell) => Items.ContainsKey(cell) || _unreadable?.Contains(cell) == true;

    public void Add(int? cell, string? json, T slot)
    {
        LiveCount++;
        if (cell is not int anchor)
            return;
        if (json == null)
            (_unreadable ??= new()).Add(anchor);
        else
            Items[anchor] = (json, slot);
    }

    public bool Matches(Dictionary<int, (string Json, T Slot)> baseline)
    {
        if (!Complete || Items.Count != baseline.Count)
            return false;
        foreach (var (cell, item) in Items)
            if (!baseline.TryGetValue(cell, out var old) || old.Json != item.Json)
                return false;
        return true;
    }

    public void Reset(Dictionary<int, (string Json, T Slot)> baseline)
    {
        baseline.Clear();
        foreach (var (cell, item) in Items)
            baseline[cell] = item;
    }

    internal readonly record struct Change(int Cell, string? Before, T Slot, string? After);

    // Refresh even an unchanged item's handle. Allocate a batch only when something changed.
    public List<Change>? Update(Dictionary<int, (string Json, T Slot)> baseline)
    {
        List<Change>? changes = null;
        foreach (var (cell, item) in Items)
        {
            baseline.TryGetValue(cell, out var old);
            if (item.Json != old.Json)
                (changes ??= new()).Add(new(cell, old.Json, old.Slot, item.Json));
            baseline[cell] = item;
        }
        if (baseline.Count != Items.Count)
        {
            foreach (var (cell, old) in baseline)
            {
                if (Occupied(cell))
                    continue;
                (changes ??= new()).Add(new(cell, old.Json, old.Slot, null));
                baseline.Remove(cell);
            }
        }
        return changes;
    }

    // SlotJson already returns a complete JSON value. Keep the original Window wire
    // format without constructing a second JSON tree for every item.
    public string ToJson() => "[" + string.Join(',', Items.Values.Select(i => i.Json)) + "]";

    public string Operations(List<Change> changes, long? sequence)
    {
        // Link moves by the actual local slot, never by name. Only the source cell
        // travels; instance IDs have no meaning in the host's game.
        Dictionary<T, int>? sources = null;
        if (sequence.HasValue && changes.Count > 1)
            foreach (var change in changes)
                if (change.Before != null && !EqualityComparer<T>.Default.Equals(change.Slot, default))
                    (sources ??= new())[change.Slot] = change.Cell;

        var json = new StringBuilder("[");
        foreach (var change in changes)
        {
            string cell = change.Cell.ToString(CultureInfo.InvariantCulture);
            if (change.Before != null)
                json.Append("{\"c\":").Append(cell).Append(",\"w\":").Append(change.Before).Append("},");
            if (change.After != null)
            {
                json.Append("{\"c\":").Append(cell).Append(",\"j\":").Append(change.After);
                if (sources != null && sources.TryGetValue(Items[change.Cell].Slot, out int source) && source != change.Cell)
                    json.Append(",\"m\":").Append(source.ToString(CultureInfo.InvariantCulture));
                json.Append("},");
            }
        }
        if (sequence is long seq)
            json.Append("{\"seq\":").Append(seq.ToString(CultureInfo.InvariantCulture)).Append("},");
        if (json.Length > 1)
            json.Length--;
        return json.Append(']').ToString();
    }
}
