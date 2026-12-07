using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.World;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Vision;

// What each player senses where they are, shared: the units they see, and those they "hear" - the game's own "?"
// (o_hearing_indicator) standing over them. Each player tells the others in the place which of the place's units
// (by the owner's sync ids, what a follower binds by and the owner goes by itself) it senses; a unit someone else
// senses that we have no information of ourselves - out of our vision, no "?" over it that we didn't make - gets
// the game's own "?" for as long as they sense it. Another player out of our vision is marked the same way, always:
// where they are is known (their game keeps telling us), so the "?" says so instead of nothing.
// A marker is the game's own object, made as the game makes its lasting ones (scr_light_grid_turn_update:
// isDuration false, turns above zero - it never expires while its owner stays unseen, and the game's Step fades it
// the moment its owner shows or dies). Made straight from the object - never via scr_hearing_indicator_create - so
// Pathfinder's mark (effect 303 on what it hears) never lands on one of ours, and one already over the unit is left
// alone: one "?" per unit, whoever made it. One we no longer want is made to expire as the game expires its own.
// How much of this runs is the host's "Shared intel" rule (ServerSettings): none - the others' reports unread and
// ours unsent, only the game's own "?" (ours: a noise, Pathfinder) and the players' marks; partial - the marking
// as above; full - a unit another player sees shows plainly: its visible forced up each frame while their report
// is fresh, and the game's own "?" over it fades as the game fades one over anything that shows.
public sealed class SenseSync
{
    // (A report of what someone senses counts for this long without another.)
    private const long FreshMs = 2500;
    // (Our own is sent at least this often, so a newcomer is told even when nothing changes.)
    private const int SendEvery = 120;
    // (A made marker's turns: above zero, and never ticked down while isDuration is false.)
    private const double MarkTurns = 10;
    // (Where the game makes one, before its Step puts it over its owner.)
    private const double Offscreen = -10000;
    // (The "Shared intel" levels, as MpSettings registers the choice's options: 0 none, 1 partial, 2 full.)
    private const int None = 0, Partial = 1, Full = 2;

    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly AreaUnits _units;
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;
    // How much of the sharing runs: the host's "Shared intel" (ServerSettings).
    private readonly Func<int> _intel;
    private int _frame;
    // (The game's "?" object - looked up once the game has it.)
    private int _indicator = -1;
    private long[] _sentIds = Array.Empty<long>();
    private string _sentPlace = "";
    // The others' reports, by slot: where they were, which units they sensed, when.
    private readonly Dictionary<int, (string Place, HashSet<long> Ids, long At)> _reports = new();
    // The "?" we made, by the unit each stands over - kept while it fades out, so a want returning reclaims it
    // instead of waiting for it to die and making another.
    private readonly Dictionary<Instance, Instance> _ours = new();
    // (The units a "?" we didn't make stands over, worked out once a pass: our own marks are not information.)
    private readonly HashSet<Instance> _heard = new();

    public SenseSync(Session session, AreaOwnership ownership, AreaUnits units, PlayerManager players,
        Func<bool> inSharedWorld, Func<int> intel)
    {
        _session = session;
        _ownership = ownership;
        _units = units;
        _players = players;
        _inSharedWorld = inSharedWorld;
        _intel = intel;
        session.On<SensePacket>(Receive);
        session.PlayerLeft += player => _reports.Remove(player.Slot);
    }

    public void Clear()
    {
        _frame = 0;
        _sentIds = Array.Empty<long>();
        _sentPlace = "";
        _reports.Clear();
        foreach (Instance unit in _ours.Keys.ToList())
            Expire(unit);
        _ours.Clear();
        _heard.Clear();
    }

    private void Receive(RemotePlayer from, SensePacket packet)
    {
        if (!Gm.InGame || OurPlayer.State()?.Place != packet.Place)
            return;
        _reports[from.Slot] = (packet.Place, new HashSet<long>(packet.Units), Environment.TickCount64);
    }

    public void Tick()
    {
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || Rooms.IsChanging
            || OurPlayer.State()?.Place is not { } place)
        {
            Clear();
            return;
        }
        if (_indicator < 0)
            _indicator = Gm.AssetGetIndex("o_hearing_indicator");
        if (_indicator < 0)
            return;
        // (The reveal keeps up with the game's own pass - it keeps putting fogged units under, so the forcing
        // can't skip a beat. The marking answers what the others sensed a moment ago: every other frame.)
        _frame++;
        Reveal(place);
        if (_frame % 2 != 0)
            return;
        Heard();
        MarkAll(place);
        Send(place);
    }

    // Which units a "?" we didn't make stands over - the game heard them (a noise, Pathfinder, a light in the fog):
    // information of ours, however it came.
    private void Heard()
    {
        _heard.Clear();
        foreach (Instance indicator in Instances.All(_indicator, includeCulled: true))
        {
            if (_ours.ContainsValue(indicator))
                continue;
            if (Instance.Of(indicator.Get("owner")) is { IsNone: false } owner && owner.Exists)
                _heard.Add(owner.Persist());
        }
    }

    private void MarkAll(string place)
    {
        // (The units a want was worked out for this pass, so a marker of ours no longer wanted is told so once.)
        var seen = new HashSet<Instance>();
        // Another player out of our vision - the game hides their stand-in as it hides an enemy - always marked.
        foreach (RemotePlayer player in _session.Players)
        {
            if (_players.UnitOf(player.Slot) is not { IsNone: false } standIn || !standIn.Exists)
                continue;
            Mark(standIn.Persist(), !standIn.Get("visible").AsBool);
            seen.Add(standIn);
        }
        // A unit someone else senses, that we have no information of ourselves. (Under "Shared intel" none this
        // is off: what the others know stays theirs.)
        if (_intel() >= Partial)
        {
            long now = Environment.TickCount64;
            var sensed = new HashSet<long>();
            foreach (var (_, report) in _reports)
                if (report.Place == place && now - report.At < FreshMs)
                    sensed.UnionWith(report.Ids);
            if (sensed.Count > 0)
            {
                // (A follower goes by the ids it binds its copies by; the owner by its own.)
                IEnumerable<(long Id, Instance Unit)> shared = _ownership.Role == AreaRole.Follower ? _units.Bound : _units.Synced;
                foreach (var (id, unit) in shared)
                {
                    if (!sensed.Contains(id) || unit is not { IsNone: false } copy || !copy.Exists)
                        continue;
                    Instance marked = copy.Persist();
                    Mark(marked, !copy.Get("visible").AsBool && !_heard.Contains(marked));
                    seen.Add(marked);
                }
            }
        }
        foreach (Instance unit in _ours.Keys.ToList())
            if (!seen.Contains(unit))
                Mark(unit, false);
    }

    // Full: what another player sees shows plainly. Each frame, every shared unit in a fresh report of theirs
    // that our own vision hasn't - so stands fogged - has its visible forced up, the game's own draw following;
    // a "?" over it fades as the game fades one over anything that shows. The frame we stop forcing it - their
    // report stale, them gone - the game's own pass puts it back under the fog: nothing of ours to clean up.
    private void Reveal(string place)
    {
        if (_intel() < Full)
            return;
        long now = Environment.TickCount64;
        var revealed = new HashSet<long>();
        foreach (var (_, report) in _reports)
            if (report.Place == place && now - report.At < FreshMs)
                revealed.UnionWith(report.Ids);
        if (revealed.Count == 0)
            return;
        // (A follower goes by the ids it binds its copies by; the owner by its own.)
        IEnumerable<(long Id, Instance Unit)> shared = _ownership.Role == AreaRole.Follower ? _units.Bound : _units.Synced;
        foreach (var (id, unit) in shared)
            if (revealed.Contains(id) && unit is { IsNone: false } copy && copy.Exists && !copy.Get("visible").AsBool)
                copy["visible"] = true;
    }

    // The unit's "?" as wanted: made (unless one we didn't make is up), kept alive while wanted, made to expire when not.
    private void Mark(Instance unit, bool wanted)
    {
        bool had = _ours.TryGetValue(unit, out Instance ours);
        if (had && !ours.Exists)
        {
            _ours.Remove(unit);
            had = false;
        }
        if (wanted)
        {
            if (!had)
            {
                // (A "?" we didn't make is showing: one per unit - leave it, and ours is made when it's gone.)
                if (_heard.Contains(unit))
                    return;
                ours = Game.CallBuiltin("instance_create_depth", Offscreen, Offscreen, 0, _indicator).AsInstance;
                if (ours.IsNone || !ours.Exists)
                    return;
                ours["owner"] = unit;
                _ours[unit] = ours;
            }
            // (As the game's lasting ones: isDuration false, turns above zero - alive till its owner shows; whatever
            // made it expire meanwhile is put right again.)
            ours["isDuration"] = false;
            ours["turns"] = MarkTurns;
        }
        else if (had && ours.Exists && !ours.Get("isDuration").AsBool)
        {
            // (As the game expires its own: it fades out, and stays ours till it's gone.)
            ours["isDuration"] = true;
            ours["turns"] = 0;
        }
    }

    private void Expire(Instance unit)
    {
        if (_ours.TryGetValue(unit, out Instance ours) && ours.Exists && !ours.Get("isDuration").AsBool)
        {
            ours["isDuration"] = true;
            ours["turns"] = 0;
        }
    }

    // What we sense here, to the others in the place: each shared unit we see or have a "?" over (theirs or ours -
    // ours is as much "we know where it is"). Sent when it changes, and now and then regardless. (Under "Shared
    // intel" none, nothing of ours goes out: the sharing is off both ways.)
    private void Send(string place)
    {
        if (_intel() < Partial || _ownership.Role == AreaRole.Alone)
            return;
        var ids = new List<long>();
        IEnumerable<(long Id, Instance Unit)> shared = _ownership.Role == AreaRole.Follower ? _units.Bound : _units.Synced;
        foreach (var (id, unit) in shared)
            if (unit is { IsNone: false } copy && copy.Exists && (copy.Get("visible").AsBool || _heard.Contains(copy.Persist())))
                ids.Add(id);
        long[] sorted = ids.OrderBy(x => x).ToArray();
        bool changed = place != _sentPlace || !sorted.SequenceEqual(_sentIds);
        if (!changed && _frame % SendEvery != 0)
            return;
        _sentPlace = place;
        _sentIds = sorted;
        foreach (int slot in _ownership.Others)
            _session.Send(new SensePacket(place, sorted), slot);
    }
}
