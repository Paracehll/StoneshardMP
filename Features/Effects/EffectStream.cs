using System;
using System.Collections.Generic;
using LiteNetLib;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Effects;

// Birth, sprite changes and disappearance matter even on a lossy connection.
// Intermediate positions and animation frames are replaced by the next sample.
internal sealed class EffectStream(Session session)
{
    private const int RefreshFrames = 15;
    private const int PhaseFrames = 5;
    private readonly Dictionary<int, (IEffectUpdate Sample, long Refreshed)> _sent = new();
    private readonly Dictionary<int, IEffectUpdate> _current = new();
    private readonly List<IEffectUpdate> _reliable = new(EffectBatchPacket.Capacity);
    private readonly List<IEffectUpdate> _motion = new(EffectBatchPacket.Capacity);
    private long _frame;
    private long _sequence;

    public int Count => _current.Count;
    public bool Contains(int id) => _current.ContainsKey(id);
    public void Add(IEffectUpdate update) => _current.TryAdd(update.InstanceId, update);

    // A creation hook can see a short-lived effect between two ticks. Remember it
    // so the next scan can suppress an identical sample or send its end.
    public bool Start(string place, IEffectUpdate update)
    {
        if (!_sent.TryAdd(update.InstanceId, (update, _frame)))
            return false;
        session.Send(new EffectBatchPacket(place, ++_sequence, [update]), delivery: DeliveryMethod.ReliableUnordered);
        return true;
    }

    public void Flush(string place)
    {
        _frame++;
        foreach (int id in _sent.Keys)
        {
            if (_current.ContainsKey(id))
                continue;
            _sent.Remove(id);
            Queue(place, new EffectEndPacket(id), _reliable);
        }
        foreach (var (id, update) in _current)
        {
            if (!_sent.TryGetValue(id, out var last) || _frame - last.Refreshed >= RefreshFrames
                || update is EffectPacket sprite && last.Sample is EffectPacket old
                    && (sprite.Sprite != old.Sprite || sprite.Speed != old.Speed || sprite.Light != old.Light))
            {
                Queue(place, update, _reliable);
                _sent[id] = (update, _frame);
            }
            else if (!update.Equals(last.Sample))
            {
                // The same sprite at the same image_speed advances locally. Correct
                // its phase every five frames, immediately on a reset or any other
                // change (including position, facing, alpha and manually set frames).
                if ((_frame - last.Refreshed) % PhaseFrames == 0 || !Playing(last.Sample, update))
                    Queue(place, update, _motion);
                _sent[id] = (update, last.Refreshed);
            }
        }
        Send(place, _reliable);
        Send(place, _motion);
        _current.Clear();
    }

    private static bool Playing(IEffectUpdate previous, IEffectUpdate current) =>
        previous is EffectPacket a && current is EffectPacket b && b.Speed > 0
        && b.Frame > a.Frame && b.Frame - a.Frame <= Math.Max(1, b.Speed)
        && a with { Frame = b.Frame } == b;

    private void Queue(string place, IEffectUpdate update, List<IEffectUpdate> batch)
    {
        batch.Add(update);
        if (batch.Count == EffectBatchPacket.Capacity)
            Send(place, batch);
    }

    private void Send(string place, List<IEffectUpdate> batch)
    {
        if (batch.Count == 0)
            return;
        // Only reliable packets can fragment. Allow unusually long modded place names.
        var delivery = batch == _reliable || place.Length > 60
            ? DeliveryMethod.ReliableUnordered : DeliveryMethod.Unreliable;
        session.Send(new EffectBatchPacket(place, ++_sequence, batch.ToArray()), delivery: delivery);
        batch.Clear();
    }

    public void Clear()
    {
        _sent.Clear();
        _current.Clear();
        _reliable.Clear();
        _motion.Clear();
    }
}

// One per sender. Ordering the whole channel would discard independent skills
// in adjacent batches. Keep an end's sequence too, so a late frame can't revive it.
internal sealed class EffectOrder
{
    private const int History = 512;
    private readonly Dictionary<int, long> _last = new();
    private long _newest, _pruned;

    public bool Accept(int id, long sequence)
    {
        if (sequence <= _newest - History || sequence <= _last.GetValueOrDefault(id))
            return false;
        _newest = Math.Max(_newest, sequence);
        _last[id] = sequence;
        if (_newest - _pruned >= History)
        {
            foreach (var (key, value) in _last)
                if (value <= _newest - History)
                    _last.Remove(key);
            _pruned = _newest;
        }
        return true;
    }
}
