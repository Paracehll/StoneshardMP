using System;

namespace StoneshardMP.Features.Chests;

// World-wide storage has its own lifetime. Area changes must neither invalidate its
// snapshots nor replay them with the area's closed chests. Tab numbers start at 1.
internal sealed class StashReplication(int tabs, Func<string, byte[]> compress)
{
    internal enum Scan { None, Changes, All }

    private const int AuditMs = 1000;
    private const int RefreshMs = 15000;
    private long _auditAt, _refreshAt;
    private bool _dirty;
    private readonly (string Json, byte[] Data)?[] _broadcast = new (string, byte[])?[tabs];
    private readonly byte[]?[] _pending = new byte[]?[tabs];

    public void Clear()
    {
        Array.Clear(_broadcast);
        Array.Clear(_pending);
        _dirty = false;
        _auditAt = _refreshAt = 0;
    }

    public void PlayersChanged() => _refreshAt = 0;
    public void ListsChanged() => _dirty = true;

    // Hooks catch game writes between windows. Audit as a fallback for changes in
    // nested items and writes from other mods that don't run any of those scripts.
    public Scan Poll(long now, bool host)
    {
        if (!host || (!_dirty && now < _auditAt && now < _refreshAt))
            return Scan.None;
        _dirty = false;
        _auditAt = now + AuditMs;
        if (now < _refreshAt)
            return Scan.Changes;
        _refreshAt = now + RefreshMs;
        return Scan.All;
    }

    // A targeted response must not suppress the next broadcast to everyone else.
    public byte[] Reply(int tab, string json) => _broadcast[tab - 1] is { } last && last.Json == json
        ? last.Data : compress(json);

    public byte[]? Broadcast(int tab, string json, bool force)
    {
        if (_broadcast[tab - 1] is { } last && last.Json == json)
            return force ? last.Data : null;
        byte[] data = compress(json);
        _broadcast[tab - 1] = (json, data);
        return data;
    }

    // ReliableOrdered delivers snapshots in host order. Closed tabs need only the
    // newest compressed payload; materialize it just before the game's load event.
    public void Defer(int tab, byte[] data) => _pending[tab - 1] = data;
    public byte[]? Pending(int tab) => _pending[tab - 1];
    public void Applied(int tab) => _pending[tab - 1] = null;
}
