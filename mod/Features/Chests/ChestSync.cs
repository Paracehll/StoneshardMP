using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json;
using System.Text.Json.Nodes;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Chests;

// Chests, barrels, tombs and the rest (the game's containers in the world) where players are together: one set of
// contents for everyone there, however many are looking in it at once. Each game keeps its containers' items in them
// (StoneForge's Containers), and the game rolls a first opening from a seed of the container's place in the world, so
// every game opens onto the same things:
// - Many may have one open at the same time. Each window is kept as the others' are: every few frames a game sends
//   what changed in its open windows, cell by cell (ChestKind.Window), and the others' windows take the same changes.
//   A cell is named by its place in the window's grid (the game's i_index), which is the same in every game - not by
//   an item's id, which is none of theirs.
// - One just opening it that another has open asks for what's in theirs (WindowRequest) and takes it as it comes
//   (WindowState): what was done to it since it last closed never reached the newcomer, whose window was rolled from
//   the container as its loot_list had it.
// - Closing it sends what's in it now (ChestKind.Closed), which the others' windows also take while they're still up,
//   and their closed containers become (Containers.SetContents) - opened, for one they'd never opened: its loot is
//   what was rolled, not rolled again. The last to close it decides what's in it.
// - Races: two games taking the same item in the same moment both see it go, and each tells the others. Whoever's
//   slot is the later has their copy taken back off their player - the same rule on both sides, so exactly one copy
//   is left. What one game put in while a window was still coming to it is kept.
// - When players come together, the place's owner (AreaOwnership) sends each container it has opened as it first sees
//   it (ChestKind.Contents): what the others have there may be older. A container open here takes nothing of that -
//   its window is newer than the owner's loot_list.
// Containers are matched by object and position (every game builds a place alike). One off screen when state for it
// comes gets it when it's next on. Where nobody else is, nothing's shared: leaving, the place's save is (WorldSync).
// Fires to cook at - campfires, firepits, hearths, the caravan's pot (o_campfire_parent) - are kept the old way, one
// cook at a time (a fire's pot is one pot): a fire keeps what's in its cooking pot in itself as a container does (its
// loot_list, saved from the cooking window as it closes), so another player trying to cook where one already is is
// told who, and what they left goes to the others - with whether the pot's still there (taken out, the fire's drawn
// without it) and whether it's lit (lighting or putting it out goes at once).
public sealed class ChestSync
{
    // (Every this many frames. How long, in ms, a race for an item is reckoned in, and how long a game answers
    // "what's in yours" after it closed it itself - enough to beat the opener's ask by a breath.)
    private const int Interval = 6;
    private const int RaceMs = 2000;
    private const int AnswerMs = 2000;

    // A taking of ours, remembered while the others hear of it: the slot as we last saw it (moved into our pockets, or
    // gone), the item as it was saved, and its name for finding it again.
    private readonly record struct Take(Instance Slot, string Json, string Name, long At);

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    private int _frame;
    // The place we're keeping, and who else was there; containers the owner has sent since (owner) - every one it has
    // seen; who has which open (by key: the slots); what we believe each of our open windows holds (by key: cell ->
    // its item as saved, and its slot as we saw it); what we've taken from them lately (by key: cell -> the taking);
    // containers we owe a window's state for (asked for and not come); and when we last closed one (to still answer
    // an ask that was on its way).
    private string? _place;
    private string _others = "";
    private readonly HashSet<string> _sent = new();
    private readonly Dictionary<string, string> _pending = new();
    private readonly Dictionary<string, HashSet<int>> _inUse = new();
    private readonly Dictionary<string, Dictionary<int, (string Json, Instance Slot)>> _baseline = new();
    private readonly Dictionary<string, Dictionary<int, Take>> _takes = new();
    private readonly HashSet<string> _awaiting = new();
    private readonly Dictionary<string, long> _closedAt = new();
    // Containers we've closed whose contents haven't gone yet (sent once they can be read: the window's gone).
    private readonly List<Instance> _closed = new();
    private bool _applying;

    public ChestSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        session.On<ChestPacket>(Receive);
        session.PlayerLeft += player =>
        {
            foreach (var (_, users) in _inUse)
                users.Remove(player.Slot);
        };
        Containers.OnOpened(context, open => Opened(open.Container));
        Containers.OnClosed(context, Closed);
        // A fire's cooking window: opening it (the fire's user event 0, lit) not while another player's cooking at it;
        // its pot's contents loaded into it (ours open); saved back as it closes (ours closed). Lit or put out: at once.
        context.OnCode("gml_Object_o_campfire_parent_Other_10",
            before: (fire, _) => !fire.IsNone && fire.Get("is_fire").AsBool && InUseByAnother(fire));
        context.OnCode("gml_Object_o_craftingFoodMenu_Other_11", after: (menu, _) =>
        {
            if (!menu.IsNone && Instance.Of(menu.Get("parent")) is { IsNone: false } fire && IsFire(fire))
                Opened(fire);
        });
        var closing = new Stack<Instance>();
        context.OnCode("gml_Object_o_craftingMenu_Other_25",
            before: (menu, _) =>
            {
                closing.Push(menu.IsNone ? default : Instance.Of(menu.Get("parent")));
                return false;
            },
            after: (_, _) =>
            {
                if (closing.Count > 0 && closing.Pop() is { IsNone: false } fire && fire.Exists && IsFire(fire))
                    Closed(fire);
            });
        context.OnCode("gml_Object_o_campfire_parent_Other_12", after: (fire, _) => Lit(fire));
    }

    public string DevSummary
        => $"{(_place ?? "-")}: {_inUse.Sum(u => u.Value.Count)} window(s) of others', {_pending.Count} state(s) waiting";

    public void Clear()
    {
        _place = null;
        _others = "";
        _sent.Clear();
        _pending.Clear();
        _inUse.Clear();
        _baseline.Clear();
        _takes.Clear();
        _awaiting.Clear();
        _closedAt.Clear();
        _closed.Clear();
    }

    public void Tick()
    {
        string? place = OurPlayer.State()?.Place;
        var here = place == null
            ? new List<int>()
            : _session.Players.Where(p => p.State?.Place == place).Select(p => p.Slot).OrderBy(s => s).ToList();
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || place == null || here.Count == 0 || Rooms.IsChanging)
        {
            if (_place != null)
                Clear();
            return;
        }
        // (A new place, or someone's come or gone: the owner sends its containers afresh; a window of someone who's
        // left goes.)
        SendClosed();
        string others = string.Join(",", here);
        bool fresh = place != _place || others != _others;
        if (fresh)
        {
            if (place != _place)
                _pending.Clear();
            _place = place;
            _others = others;
            _sent.Clear();
            foreach (var (key, users) in _inUse.ToList())
            {
                users.RemoveWhere(slot => !here.Contains(slot));
                if (users.Count == 0)
                    _inUse.Remove(key);
            }
        }
        else if (++_frame % Interval != 0)
            return;
        bool owner = _ownership.Place == place && _ownership.Role == AreaRole.Owner;
        int sent = 0, applied = 0;
        // Our open windows: what changed in one since we last looked goes to the others, cell by cell.
        foreach (OpenContainer open in Containers.Open())
        {
            if (open.Window.IsNone || open.Container.IsNone || IsFire(open.Container) || !Shared(open.Container))
                continue;
            Reconcile(open);
        }
        // Containers shut here, on screen: what came for them while they were off screen, and the owner's say as it
        // first sees them (one it has opened - one it hasn't is as every game rolls it).
        foreach (Instance container in All())
        {
            if (IsOpen(container))
                continue;
            string key = KeyOf(container);
            if (_pending.Remove(key, out string? json))
            {
                Apply(container, json);
                applied++;
                continue;
            }
            if (owner && _sent.Add(key) && (IsFire(container) || Containers.HasBeenOpened(container)) && ContentsOf(container) is { } contents)
            {
                Send(ChestKind.Contents, key, contents);
                sent++;
            }
        }
        if (fresh && sent > 0)
            _context.Log($"Containers here: sent {sent} opened one(s) to the others");
        if (applied > 0)
            _context.Log($"Containers here: {applied} made as the others have them");
    }

    // ---- ours ----

    // Before a fire's cooking window opens: if another player here is cooking at it, it stays shut (the game's own
    // code skipped), and we're told who. (Containers proper open for anyone.)
    private bool InUseByAnother(Instance fire)
    {
        if (_place == null || fire.IsNone || !Shared(fire) || !_inUse.TryGetValue(KeyOf(fire), out var users)
            || users.Count == 0)
            return false;
        int slot = users.Min();
        string who = _session.Players.FirstOrDefault(p => p.Slot == slot)?.Name ?? "Someone";
        Game.CallScript("scr_actionsLogAddMessage", default, $"{who} is cooking at it.");
        return true;
    }

    // Ours just opened: whoever else has it open is told, and - a container, not a fire's cooking window - its
    // window's start is noted, what came for it while it was off screen is taken, and those with it open are asked
    // what's in theirs (what they did to it since it last closed never reached us).
    private void Opened(Instance container)
    {
        if (_place == null || container.IsNone || !Shared(container))
            return;
        string key = KeyOf(container);
        _session.Send(new ChestPacket(_place, key, ChestKind.Opened, Array.Empty<byte>()));
        if (IsFire(container))
            return;
        OpenContainer open = Containers.Open().FirstOrDefault(o => o.Container.Equals(container));
        if (open.Window.IsNone)
            return;
        var baseline = Base(key);
        baseline.Clear();
        foreach (var (cell, item, _) in WindowItems(open))
            baseline[cell] = (item, default);
        if (_pending.Remove(key, out string? json))
            TakeSnapshot(key, json, "another game");
        if (_inUse.TryGetValue(key, out var users) && users.Count > 0)
        {
            _awaiting.Add(key);
            foreach (int slot in users)
                _session.Send(new ChestPacket(_place, key, ChestKind.WindowRequest, Array.Empty<byte>()), slot);
        }
    }

    // Ours closed: what's in it now is what our window (or a fire's cooking pot) had - to the others, sent once it can
    // be read: the window's gone. What we kept for it - its baseline, our takings, a window asked for - is done with;
    // but a moment's answers still go out to one opening it as we closed.
    private void Closed(Instance container)
    {
        if (_applying || _place == null || OurPlayer.State()?.Place != _place || !Shared(container))
            return;
        string key = KeyOf(container);
        _pending.Remove(key);
        _baseline.Remove(key);
        _takes.Remove(key);
        _awaiting.Remove(key);
        _closedAt[key] = Environment.TickCount64;
        _closed.Add(container);
        SendClosed();
    }

    // Our closed containers' contents, to the others - each once it can be read (never sent empty for not knowing).
    private void SendClosed()
    {
        for (int i = _closed.Count - 1; i >= 0; i--)
        {
            Instance container = _closed[i];
            if (!container.Exists)
                _closed.RemoveAt(i);
            else if (ContentsOf(container) is { } contents)
            {
                _closed.RemoveAt(i);
                Send(ChestKind.Closed, KeyOf(container), contents);
            }
        }
    }

    // A fire lit or put out (by us): how it is now, to the others at once.
    private void Lit(Instance fire)
    {
        if (_applying || _place == null || fire.IsNone || OurPlayer.State()?.Place != _place || !Shared(fire) || IsOpen(fire))
            return;
        if (ContentsOf(fire) is { } contents)
        {
            Send(ChestKind.Contents, KeyOf(fire), contents);
            // (For #28, a fire's light not reaching the others.)
            _context.Log($"{KeyOf(fire)} {(fire.Get("image_speed").AsReal != 0 ? "lit" : "put out")}: sent");
        }
    }

    // One of our open windows against what we last knew of it: what changed goes to the others (a cell now holding an
    // item as saved, or an empty one - {"c": cell, "e": true} for empty, "j" the item as saved otherwise). What left a
    // cell here is remembered a moment, so two games taking the same item in the same moment can be settled.
    private void Reconcile(OpenContainer open)
    {
        string key = KeyOf(open.Container);
        var baseline = Base(key);
        var now = WindowItems(open);
        var ops = new JsonArray();
        foreach (var (cell, json, slot) in now)
        {
            if (baseline.TryGetValue(cell, out var was) && was.Json == json)
            {
                baseline[cell] = (json, slot);          // (the same item: its slot noted, for a race to be settled by)
                continue;
            }
            baseline[cell] = (json, slot);
            ops.Add(new JsonObject { ["c"] = cell, ["j"] = JsonNode.Parse(json) });
            if (_takes.TryGetValue(key, out var takes))
                takes.Remove(cell);                     // (something is in the cell again: our taking from it is over)
        }
        foreach (var (cell, was) in baseline.ToList())
        {
            if (now.Any(n => n.Cell == cell))
                continue;
            if (was.Slot.Exists && !now.Any(n => n.Slot.Equals(was.Slot)))
                continue;                               // (the slot's still in the window, just unsavable this pass: the next says)
            baseline.Remove(cell);
            ops.Add(new JsonObject { ["c"] = cell, ["e"] = true });
            Takes(key)[cell] = new Take(was.Slot, was.Json, NameOf(was.Json), Environment.TickCount64);
        }
        if (ops.Count > 0)
            Send(ChestKind.Window, key, ops.ToJsonString());
    }

    // Our open window's contents, as saved items - to a game just opening it, to make its window the same.
    private static string WindowJson(OpenContainer open)
    {
        var items = new JsonArray();
        foreach (var (_, json, _) in WindowItems(open))
            items.Add(JsonNode.Parse(json));
        return items.ToJsonString();
    }

    // ---- what the others' windows did ----

    // What another game's open window just did here, cell by cell - and where we raced it for the same item, who
    // keeps it: whoever's slot is the later has their copy taken back, the same rule on both sides.
    private void ApplyWindowOps(string key, string json, RemotePlayer from)
    {
        try
        {
            ApplyWindowOpsSafe(key, json, from);
        }
        catch (Exception e)
        {
            _context.Log($"Containers here: {from.Name}'s change to {key} stopped - {e.Message}");
        }
    }

    private void ApplyWindowOpsSafe(string key, string json, RemotePlayer from)
    {
        if (JsonNode.Parse(json) is not JsonArray ops)
            return;
        OpenContainer open = WindowOf(key);
        if (open.Window.IsNone)
            return;                                     // (not open here: the closing tell will settle what's in it)
        var baseline = Base(key);
        foreach (JsonObject op in ops.OfType<JsonObject>())
        {
            int cell = op["c"]?.GetValue<int>() ?? -1;
            if (cell < 0)
                continue;
            if (op["e"] is not null)                    // empty: the item left their window (taken, moved, used up)
            {
                if (SlotAt(open, cell) is { } taken)
                {
                    ItemDestroy(taken.Slot);
                    baseline.Remove(cell);
                    continue;
                }
                if (_takes.TryGetValue(key, out var takes) && takes.Remove(cell, out Take race)
                    && Environment.TickCount64 - race.At < RaceMs)
                {
                    if (_session.Slot > from.Slot)
                        Revert(race, from);             // (both took it: the later slot's copy goes back)
                    continue;
                }
                baseline.Remove(cell);
                continue;
            }
            if (op["j"] is not JsonArray item)
                continue;
            string saved = item.ToJsonString();
            if (SlotAt(open, cell) is { } held && SlotJson(held.Slot) == saved)
            {
                baseline[cell] = (saved, held.Slot);    // (as they have it already)
                continue;
            }
            if (_takes.TryGetValue(key, out var mine) && mine.TryGetValue(cell, out Take ours) && ours.Json == saved)
                continue;                               // (an item we took, as it was when we took it: ours stays taken)
            if (SlotAt(open, cell) is { } there)
                ItemDestroy(there.Slot);                // (theirs is what the cell holds now)
            if (LoadItem(open, saved, cell))
            {
                // (As it reads back here, not as it was sent: the next look at the window won't see a difference to
                // send again.)
                if (SlotAt(open, cell) is { } made && SlotJson(made.Slot) is { } read)
                    baseline[cell] = (read, made.Slot);
                else
                    baseline[cell] = (saved, default);
            }
            else
                _context.Log($"Containers here: couldn't make {NameOf(item)} as {from.Name} has it");
        }
    }

    // We lost the race for an item (another game's player took it the same moment we did): ours goes back off our
    // player. The slot we took it in may still be it (the game moved it into our pockets) - else it's found by name.
    private void Revert(Take race, RemotePlayer from)
    {
        if (race.Slot.Exists)
        {
            if (Instance.Of(race.Slot.Get("owner")).Equals(Inventory.Owner))
            {
                ItemDestroy(race.Slot);
                _context.Log($"{race.Name} was taken by {from.Name} the same moment - yours is taken off you");
                return;
            }
            _context.Log($"{race.Name} was taken by {from.Name} the same moment - it has already moved on");
            return;
        }
        foreach (InventoryItem item in Inventory.Items())
            if (race.Name.Length > 0 && item.Name == race.Name)
            {
                ItemDestroy(item.Slot);
                _context.Log($"{race.Name} was taken by {from.Name} the same moment - yours is taken off you");
                return;
            }
        _context.Log($"{race.Name} was taken by {from.Name} the same moment - our copy couldn't be found to take back");
    }

    // What another game knows is in this container, made true in our open window as well - their window while they
    // have it open, or what they had as they closed it. What we took or put in while it was coming stays ours (what
    // we took, by the item it was; what we put in, by its cell having nothing as we last shared); the rest is as they
    // have it.
    private void TakeSnapshot(string key, string json, string who)
    {
        try
        {
            TakeSnapshotSafe(key, json, who);
        }
        catch (Exception e)
        {
            _context.Log($"Containers here: {who}'s window for {key} couldn't be taken - {e.Message}");
        }
    }

    private void TakeSnapshotSafe(string key, string json, string who)
    {
        if (JsonNode.Parse(json) is not JsonArray items)
            return;
        OpenContainer open = WindowOf(key);
        if (open.Window.IsNone)
            return;
        var baseline = Base(key);
        var now = WindowItems(open);
        var wanted = new Dictionary<int, string>();
        foreach (JsonNode? entry in items)
            if (entry is JsonArray item && ItemCell(item) is int cell)
                wanted[cell] = item.ToJsonString();
        // What each side's cells say: ours the same as theirs, or a put of ours that hasn't gone yet - ours stays;
        // theirs differing, or a cell empty here that theirs holds - theirs is what it is now. A cell we took from
        // stays empty even where theirs holds the item we took, as it was when we took it.
        var keep = new HashSet<int>();
        var load = new Dictionary<int, string>();
        foreach (var (cell, item) in wanted)
        {
            if (_takes.TryGetValue(key, out var takes) && takes.TryGetValue(cell, out Take ours) && ours.Json == item)
                continue;
            (int Cell, string Json, Instance Slot) mine = now.FirstOrDefault(n => n.Cell == cell);
            if (mine.Json == item)
            {
                keep.Add(cell);
                baseline[cell] = (item, mine.Slot);
            }
            else if (mine.Json != null && !baseline.ContainsKey(cell))
                keep.Add(cell);                          // (our put in it, not yet gone: ours stays)
            else
                load[cell] = item;
        }
        int made = 0, gone = 0;
        foreach (var (cell, _, slot) in now)
        {
            if (keep.Contains(cell) || load.ContainsKey(cell) || !baseline.ContainsKey(cell))
                continue;
            ItemDestroy(slot);                           // theirs no longer has it - gone here too
            baseline.Remove(cell);
            gone++;
        }
        foreach (var (cell, item) in load)
        {
            if (LoadItem(open, item, cell))
            {
                // (As it reads back here, not as it was sent: the next look at the window won't see a difference to
                // send again.)
                if (SlotAt(open, cell) is { } put && SlotJson(put.Slot) is { } read)
                    baseline[cell] = (read, put.Slot);
                else
                    baseline[cell] = (item, default);
                made++;
            }
            else
                _context.Log($"Containers here: couldn't make an item for {key} as {who} has it");
        }
        if (made + gone > 0)
            _context.Log($"Containers here: {key} set as {who} has it - made {made}, gone {gone}");
    }

    // Another game just opened it and wants what we have: our window if it's open here, else what we closed it with
    // (a moment ago - enough to beat their open by a breath).
    private void AnswerWindow(RemotePlayer to, string key)
    {
        OpenContainer open = WindowOf(key);
        string? json;
        if (!open.Window.IsNone)
            json = WindowJson(open);
        else if (_closedAt.TryGetValue(key, out long at) && Environment.TickCount64 - at < AnswerMs
            && All().FirstOrDefault(c => KeyOf(c) == key) is { IsNone: false } closed && ContentsOf(closed) is { } had)
            json = had;
        else
            return;
        Send(ChestKind.WindowState, key, json, to.Slot);
    }

    // ---- the game's side of it ----

    // What's in a container, as the others are sent it (null: can't be read now - open). A fire's: its pot's contents,
    // whether the pot's there (which of its looks it has: 0, with it), and whether it's lit.
    private static string? ContentsOf(Instance container)
    {
        if (IsOpen(container) || Containers.ContentsJson(container) is not { } items)
            return null;
        if (!IsFire(container))
            return items;
        return new JsonObject
        {
            ["items"] = JsonNode.Parse(items),
            ["look"] = PotLook(container),
            ["lit"] = container.Get("image_speed").AsReal != 0,
        }.ToJsonString();
    }

    // Which of a fire's looks it has (sprite_array: 0 with its pot, 1 without; -1, none).
    private static int PotLook(Instance fire)
    {
        using GmArray? looks = fire.Get("sprite_array").AsArray;
        for (int i = 0; looks != null && i < looks.Length; i++)
            if (looks[i].AsReal == fire.Get("sprite_index").AsReal)
                return i;
        return -1;
    }

    private void Apply(Instance container, string json)
    {
        _applying = true;
        try
        {
            if (IsFire(container))
                ApplyFire(container, json);
            else if (!Containers.SetContents(container, json))
                _context.Log($"Containers here: couldn't make {KeyOf(container)} as the others have it");
        }
        finally { _applying = false; }
    }

    // A fire as another game has it: its pot's contents, its look (the pot there or not), lit or out.
    private void ApplyFire(Instance fire, string json)
    {
        if (JsonNode.Parse(json) is not JsonObject state || state["items"] is not JsonArray items
            || !Containers.SetContents(fire, items.ToJsonString()))
        {
            _context.Log($"Containers here: couldn't make {KeyOf(fire)} as the others have it");
            return;
        }
        int look = state["look"]?.GetValue<int>() ?? -1;
        using (GmArray? looks = fire.Get("sprite_array").AsArray)
            if (looks != null && look >= 0 && look < looks.Length && fire.Get("sprite_index").AsReal != looks[look].AsReal)
            {
                fire["sprite_index"] = looks[look];
                Game.CallScript("scr_set_hl", fire);
            }
        bool lit = state["lit"]?.GetValue<bool>() ?? false;
        if (lit != (fire.Get("image_speed").AsReal != 0))
        {
            // (Its step does the rest: light, sound, smoke - as lighting it does.)
            fire["image_speed"] = lit ? 0.8 : 0;
            if (!lit)
                fire["image_index"] = 0;
            _context.Log($"{KeyOf(fire)} {(lit ? "lit" : "put out")} as the others have it" + (lit && !Instance.Of(fire.Get("light")).Exists ? " - but it has no light" : ""));
        }
    }

    // ---- network ----

    private void Send(ChestKind kind, string key, string json, int to = Session.Everyone)
        => _session.Send(new ChestPacket(_place!, key, kind, JoinCompression.Compress(json)), to);

    private void Receive(RemotePlayer from, ChestPacket packet)
    {
        if (!Gm.InGame || Rooms.IsChanging || OurPlayer.State()?.Place != packet.Place)
            return;
        switch (packet.Kind)
        {
            case ChestKind.Opened:
                Use(packet.Key).Add(from.Slot);
                return;
            case ChestKind.WindowRequest:
                AnswerWindow(from, packet.Key);
                return;
            case ChestKind.WindowState:
                if (_awaiting.Remove(packet.Key))
                    TakeSnapshot(packet.Key, JoinCompression.Decompress(packet.Data), from.Name);
                return;
            case ChestKind.Window:
                ApplyWindowOps(packet.Key, JoinCompression.Decompress(packet.Data), from);
                return;
        }
        // Closed (theirs no longer), or the owner's as it is: ours made the same - now, if it's on screen and shut
        // here; else when it is. One open here takes a closer's state into its window instead (their closing is newer
        // than what our window was rolled from); the owner's say is of its loot_list, older than a live window.
        if (packet.Kind == ChestKind.Closed && Use(packet.Key) is { } users && users.Remove(from.Slot) && users.Count == 0)
            _inUse.Remove(packet.Key);
        string json = JoinCompression.Decompress(packet.Data);
        Instance found = All().FirstOrDefault(c => KeyOf(c) == packet.Key);
        if (found.IsNone)
        {
            _pending[packet.Key] = json;
            return;
        }
        if (IsOpen(found) && !IsFire(found))
        {
            if (packet.Kind == ChestKind.Closed)
                TakeSnapshot(packet.Key, json, from.Name);
            return;
        }
        Apply(found, json);
    }

    // ---- the pieces ----

    // The shared containers on screen here: both kinds, and fires to cook at.
    private static IEnumerable<Instance> All()
        => Instances.All(GameObjectId.c_container).Concat(Instances.All(GameObjectId.c_abstract_chest))
            .Concat(Instances.All(GameObjectId.o_campfire_parent).Where(f => !f.Get("persistent").AsBool)).Where(Shared);

    // A fire to cook at (its pot's contents its loot_list).
    private static bool IsFire(Instance container)
        => Gm.ObjectIsAncestor(container.Get("object_index").AsInt, (int)GameObjectId.o_campfire_parent)
            || container.Get("object_index").AsInt == (int)GameObjectId.o_campfire_parent;

    // Open here: its window (a container's), or its cooking window (a fire's: its pot's contents are in it till it closes).
    private static bool IsOpen(Instance container)
        => Containers.IsOpen(container)
            || (IsFire(container) && Instances.All(GameObjectId.o_craftingMenu).Any(m => Instance.Of(m.Get("parent")).Equals(container)));

    // A container in the world (its own loot list) - not a bag the player carries, nor a player's own stash (each
    // player's: o_player_chest).
    private static bool Shared(Instance container)
        => container.Get("loot_list").Kind == GmKind.Real && Gm.ObjectGetName(container.Get("object_index").AsInt) != "o_player_chest";

    // A container's key: its object and position - the same container in every game, which build the place alike.
    private static string KeyOf(Instance container)
        => $"{Gm.ObjectGetName(container.Get("object_index").AsInt)}_{Math.Floor(container.Get("x").AsReal)}_{Math.Floor(container.Get("y").AsReal)}";

    private HashSet<int> Use(string key)
    {
        if (!_inUse.TryGetValue(key, out var users))
            _inUse[key] = users = new HashSet<int>();
        return users;
    }

    // What we believe an open window here holds, cell by cell - started as it opened, kept as our changes and the
    // others' go by.
    private Dictionary<int, (string Json, Instance Slot)> Base(string key)
    {
        if (!_baseline.TryGetValue(key, out var baseline))
            _baseline[key] = baseline = new Dictionary<int, (string, Instance)>();
        return baseline;
    }

    private Dictionary<int, Take> Takes(string key)
    {
        if (!_takes.TryGetValue(key, out var takes))
            _takes[key] = takes = new Dictionary<int, Take>();
        return takes;
    }

    // The window of a container open here (none: it isn't).
    private static OpenContainer WindowOf(string key)
        => Containers.Open().FirstOrDefault(o => !o.Container.IsNone && KeyOf(o.Container) == key);

    // An open window's items, cell by cell: the cell (its place in the window's grid - the game's i_index), the item
    // as the game saves one, and the slot itself. One without a savable data map (being made or taken apart) left out.
    private static List<(int Cell, string Json, Instance Slot)> WindowItems(OpenContainer open)
    {
        var items = new List<(int, string, Instance)>();
        foreach (InventoryItem item in open.Items())
        {
            if (!item.Slot.Exists || SlotJson(item.Slot) is not { } json)
                continue;
            items.Add((item.Slot.Get("i_index").AsInt, json, item.Slot));
        }
        return items;
    }

    // The item in a window's cell (none: the cell is empty).
    private static InventoryItem? SlotAt(OpenContainer open, int cell)
    {
        foreach (InventoryItem item in open.Items())
            if (item.Slot.Exists && item.Slot.Get("i_index").AsInt == cell)
                return item;
        return null;
    }

    // An item slot saved as the game saves one (scr_save_item_single's entry: its name, its data, where it lay, its
    // charge and stack), to go to another game and back; null if its data map is gone (a slot being made or taken
    // apart). The entry and the data copy in it are read and let go.
    private static string? SlotJson(Instance slot)
    {
        GmValue data = slot.Get("data");
        if (data.IsUndefined || !Game.CallBuiltin("ds_exists", data, 1).AsBool)
            return null;
        GmValue clone = Game.CallScript("ds_map_clone", default, data);
        GmValue id = Game.CallBuiltin("ds_map_find_value", clone, "idName");
        string name = id.Kind == GmKind.String && id.AsString.Length > 0
            ? id.AsString
            : Gm.ObjectGetName(slot.Get("object_index").AsInt);
        GmValue saved = Game.CallScript("scr_save_item_single", default, name, clone, -4, -4, slot.Get("i_index"),
            slot.Get("charge"), slot.Get("stack"), false, false, "N/A");
        if (DsList.From(saved) is not { } entry)
        {
            if (Game.CallBuiltin("ds_exists", clone, 1).AsBool)
                Game.CallBuiltin("ds_map_destroy", clone);
            return null;
        }
        string json = entry.ToJson();
        // (The entry holds the data copy nested in it - freeing it frees that. Not nested: freed itself.)
        if (!entry.IsMap(1) && entry[1] is { Kind: GmKind.Real } own && Game.CallBuiltin("ds_exists", own, 1).AsBool)
            Game.CallBuiltin("ds_map_destroy", own);
        entry.Destroy();
        return json;
    }

    // Puts an item (as another game saved it) into an open window, in the cell it lay in there. The game's own
    // loading of a container's saved items (scr_loadContainerContent) does the making - as the game's opening of a
    // container does. False if the item couldn't be made.
    private static bool LoadItem(OpenContainer open, string json, int cell)
    {
        if (DsList.FromJson(json) is not { } item)
            return false;
        DsList batch = DsList.Create();
        try
        {
            batch.Add(item.Id);
            var before = open.Items().Select(i => i.Slot).ToHashSet();
            Game.CallScript("scr_loadContainerContent", default, batch.Id, open.Window.Get("object_index"), -4, open.Window, false, false);
            foreach (InventoryItem made in open.Items())
                if (!before.Contains(made.Slot) && made.Slot.Get("i_index").AsInt != cell)
                    made.Slot.Set("i_index", cell);    // (the loader puts it in the first free cell: back to where it lay)
            return true;
        }
        finally { batch.Destroy(); }
    }

    // An item slot taken away as the game does (its own leaving first - taken off, if it was on).
    private static void ItemDestroy(Instance slot)
        => Game.CallScript("scr_item_destroy", default, slot, true);

    // A saved item's cell in the window it was saved from (the game keeps it in its entry); null where it has none.
    private static int? ItemCell(JsonArray item)
        => item.Count > 4 && item[4] is { } index && index.GetValueKind() == JsonValueKind.Number && index.GetValue<int>() >= 0
            ? index.GetValue<int>() : null;

    // A saved item's name (its entry's first value, the game's save of it).
    private static string NameOf(JsonArray item)
        => item.Count > 0 && item[0]?.GetValueKind() == JsonValueKind.String ? item[0]!.GetValue<string>() : "";

    private static string NameOf(string json)
        => JsonNode.Parse(json) is JsonArray item ? NameOf(item) : "";
}
