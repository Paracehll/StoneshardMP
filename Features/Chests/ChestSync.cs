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
//   what changed in its open windows, cell by cell (ChestKind.Window). A cell is named by where the item lies as the
//   game addresses its cells - the cell's container among the window's, and its place in that container - the same
//   two numbers the game saves with an item and lays it back with (scr_save_item, scr_loadContainerContent), so a
//   window of several containers (the cooking pot's) has no two cells of one name. A change says what the cell held
//   as its sender believed it held (its "w"), so a change made against stale news never simply overwrites what a
//   newer change has already put there. Two words for one cell are settled the same way in every game: whoever's
//   slot is the earlier keeps the cell, and what the later had there moves aside - another cell of the window, else
//   the player's pockets, else the ground at their feet. Nothing is destroyed for losing its cell.
// - The host may have it otherwise ("Enable Container Mutex Lock"): only one player has a container open - another
//   player's opening of one that's someone's stops before it starts (the game's own opening skipped, and the game's
//   log tells them who's looking in it); two opening the same one in one breath are settled as ever: the last to
//   close it decides what's in it.
// - Two games taking the same item in the same moment both see it go, and each tells the others (the taking is said
//   with what the cell held). Whoever's slot is the later has their copy taken back off their player - the same rule
//   on both sides, so exactly one copy is left. A swap is said the same way (what it displaced, then what it put in
//   the cell), so two games swapping the same item settle as double-takes do.
// - One just opening it that another has open asks for what's in theirs (WindowRequest) and takes it as it comes
//   (WindowState): what was done to it since it last closed never reached the newcomer, whose window was rolled from
//   the container as its loot_list had it.
// - Closing it sends what's in it now (ChestKind.Closed), which the others' windows also take while they're still
//   up, and their closed containers become (Containers.SetContents) - opened, for one they'd never opened: its loot
//   is what was rolled, not rolled again. The last to close it decides what's in it: every close carries a stamp (how
//   new the sender says it is), and a game takes news of a container only if it's newer than what it holds of it - so
//   the place's owner's catch-up word (ChestKind.Contents, sent as players come together) stands only where nothing
//   newer is held. What one game put in while a window was still coming to it is kept.
// - A close waits to be said till it can be: read once the window is well shut, sent once the session carries, and
//   said again when players come together, for whoever was away when it closed.
// Containers are matched by object and position (every game builds a place alike). One off screen when state for it
// comes gets it when it's next on. Where nobody else is, nothing's shared: leaving, the place's save is (WorldSync).
// Fires to cook at - campfires, firepits, hearths, the caravan's pot (o_campfire_parent) - are windows like the rest:
// many may cook at one fire at once, the pot and what's around it going between the cooking windows cell by cell, and
// what each left is saved in the fire (its loot_list) as each window closes - the last to close it decides, by stamp.
// Whether the pot's still there (taken out, the fire's drawn without it) and whether it's lit go at once, where no
// cooking window is open.
// The caravan's storage - its four tabs (caravanStashDataList1-4, the game keeps them in the save data, not in a
// container in the world) - is windows too: many may have it open at once, and each tab is shared the way a
// container's cell is, under its own key (caravan_stash_1 and on). The game saves a tab's open window back into
// its list every turn; that word is the window's own, never taken into the window it came from. What changes a
// tab outside any window (fodder taken for the horses, gold counted out of it) is noticed against what we last
// knew of it and goes out stamped.
public sealed class ChestSync
{
    // (Every this many frames. How long, in ms, a race for an item is reckoned in, how long a game answers
    // "what's in yours" after it closed it itself - enough to beat the opener's ask by a breath - and how many
    // tries a container on screen gets at taking what's waiting for it before it's given up on.)
    private const int Interval = 6;
    private const int RaceMs = 2000;
    private const int AnswerMs = 2000;
    private const int TryLimit = 5;

    // The containers whose opening is their own user event 3: the two kinds (c_container - barrels, tombs, corpses...;
    // c_abstract_chest - chests), and those of theirs with their own that doesn't call their kind's (their own loot).
    private static readonly string[] OpenEvents =
    {
        "c_container", "c_abstract_chest",
        "o_ProselyteContractChest01", "o_ProselyteContractChest02", "o_ProselyteContractChest03", "o_cryptContractChest01",
        "o_cryptContractChestBlacktablet", "o_tomb_special", "o_carvancoop", "o_CaravanPigeonCage", "o_CraftingTable_hl",
        "o_prisoncart_container", "o_tcorpse", "o_tcorpse1", "o_tutorstand", "o_lootcrate1", "o_prolog_archives",
        "o_prolog_archives02", "o_prolog_archives03", "o_prolog_archives05", "o_prologuewfallcorpse", "o_abbeybarrels01",
        "o_whitchousecontainer02", "o_whitchousecontainer03", "o_whitchousecontainer04", "o_chickencoop01", "o_barrels02",
    };

    // The caravan's storage's four tabs, the globals their items are kept in.
    private static readonly string[] StashTabs = { "caravanStashDataList1", "caravanStashDataList2", "caravanStashDataList3", "caravanStashDataList4" };

    // A taking of ours, remembered while the others hear of it: the slot as we last saw it (moved into our pockets, or
    // gone), the item as it was saved, and its name for finding it again.
    private readonly record struct Take(Instance Slot, string Json, string Name, long At);

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    private readonly Func<bool> _containerMutex;
    private int _frame;
    // The place we're keeping, and who else was there; containers the owner has sent since (owner) - every one it has
    // seen; who has which open (by key: the slots); what we believe each of our open windows holds (by key: cell ->
    // its item as saved, and its slot as we saw it); what we've taken from them lately (by key: cell -> the taking);
    // who last set each cell of an open window of ours (by key: cell -> the slot of the game whose word it is: ours
    // for what we did, theirs for what came from them - two words for one cell are settled by these); how new the
    // news we hold of each container is (by key: its stamp); our closes not yet known said - said again as players
    // come together; news waiting for its container (by key: what, how new, and how often it failed to go in);
    // containers we owe a window's state for (asked for and not come); and when we last closed one (to still answer
    // an ask that was on its way).
    private string? _place;
    private string _others = "";
    private readonly HashSet<string> _sent = new();
    private readonly Dictionary<string, (string Json, long Stamp, int Tries)> _pending = new();
    private readonly Dictionary<string, HashSet<int>> _inUse = new();
    // Containers another player has opened here: unlocked in our game too (they unlocked or picked it), next time
    // one is seen on screen.
    private readonly HashSet<string> _unlock = new();
    private readonly Dictionary<string, Dictionary<int, (string Json, Instance Slot)>> _baseline = new();
    private readonly Dictionary<string, Dictionary<int, Take>> _takes = new();
    private readonly Dictionary<string, Dictionary<int, int>> _writer = new();
    private readonly Dictionary<string, long> _held = new();
    private readonly Dictionary<string, (string Json, long Stamp)> _owed = new();
    private readonly HashSet<string> _awaiting = new();
    private readonly Dictionary<string, long> _closedAt = new();
    // What each cell of an open window of ours last stood as by nobody's hand of ours - the word it opened with,
    // or the one another game's word left when ours lost to it: our game tells an item's look in its data where
    // the game's own save keeps it out, so the same items never read alike across the two forms, and a foreign
    // word for a cell we didn't write is ours to lose, not a put of ours to keep - gone, and theirs made, however
    // often the same word comes.
    private readonly Dictionary<string, Dictionary<int, string>> _rolled = new();
    // What we last knew each of the caravan's storage's tabs held: a change against it is one made outside any
    // window (fodder taken for the horses, gold counted out), and is to be sent.
    private readonly string[] _tabLast = new string[StashTabs.Length];
    // Containers we've closed whose contents haven't gone yet (read once they can be, sent once the session carries).
    private readonly List<(Instance Container, long Stamp)> _closed = new();
    // How high our stamps have gone: the wall clock's the floor, so what we do after the game has been shut and
    // opened again stands newer than what went before it.
    private long _stamp;
    private bool _applying;

    public ChestSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld,
        Func<bool> containerMutex)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        _containerMutex = containerMutex;
        session.On<ChestPacket>(Receive);
        session.PlayerLeft += player =>
        {
            foreach (var (_, users) in _inUse)
                users.Remove(player.Slot);
        };
        Containers.OnOpened(context, open => Opened(open.Container, open));
        Containers.OnClosed(context, Closed);
        // Opening a container (its user event 3: its loot rolled the first time, its window made): not one another
        // player has open (the mutex lock, the host's word). The containers whose opening is their own user event 3:
        // the two kinds (c_container - barrels, tombs, corpses...; c_abstract_chest - chests), and those of theirs
        // with their own that doesn't call their kind's (their own loot).
        foreach (string obj in OpenEvents)
            context.OnCode($"gml_Object_{obj}_Other_13", before: (container, _) => _containerMutex() && InUseByAnother(container));
        // A fire's cooking window: opening it (the fire's user event 0, lit) not while another player's cooking at it.
        context.OnCode("gml_Object_o_campfire_parent_Other_10",
            before: (fire, _) => _containerMutex() && !fire.IsNone && fire.Get("is_fire").AsBool && InUseByAnother(fire));
        // A fire's cooking window: its pot's contents loaded into it (ours open), saved back as it closes (ours
        // closed). Lit or put out: at once. Many may cook at one fire; the window's not the game's container window,
        // so it comes here in hand.
        context.OnCode("gml_Object_o_craftingFoodMenu_Other_11", after: (menu, _) =>
        {
            if (!menu.IsNone && Instance.Of(menu.Get("parent")) is { IsNone: false } fire && IsFire(fire))
                Opened(fire, new OpenContainer(menu));
        });
        // The caravan's storage: a tab of it loaded (opened, or another come up), and saved back (closed, or another
        // come up) - the game's one save and one load of them.
        context.OnCode("gml_Object_o_stash_inventory_Other_14", after: (window, _) => StashOpened(window));
        context.OnCode("gml_Object_o_stash_inventory_Other_13", after: (window, _) => StashSaved(window));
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
        => $"{(_place ?? "-")}: {_inUse.Sum(u => u.Value.Count)} window(s) of others', {_pending.Count} state(s) waiting, {_owed.Count} close(s) not known gone";

    public void Clear()
    {
        _place = null;
        _others = "";
        _sent.Clear();
        _pending.Clear();
        _inUse.Clear();
        _unlock.Clear();
        _baseline.Clear();
        _rolled.Clear();
        _takes.Clear();
        _writer.Clear();
        _held.Clear();
        _owed.Clear();
        _awaiting.Clear();
        _closedAt.Clear();
        _closed.Clear();
        for (int i = 0; i < _tabLast.Length; i++)
            _tabLast[i] = "";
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
        // left goes; and what we closed while they were away is said again, for whoever missed it.)
        SendClosed();
        string others = string.Join(",", here);
        bool fresh = place != _place || others != _others;
        if (fresh)
        {
            if (place != _place)
            {
                _pending.Clear();
                _unlock.Clear();
            }
            _place = place;
            _others = others;
            _sent.Clear();
            foreach (var (key, users) in _inUse.ToList())
            {
                users.RemoveWhere(slot => !here.Contains(slot));
                if (users.Count == 0)
                    _inUse.Remove(key);
            }
            foreach (var (key, owed) in _owed)
                Send(ChestKind.Closed, key, owed.Json, Session.Everyone, owed.Stamp);
            if (_owed.Count > 0)
                _context.Log($"Containers here: {_owed.Count} close(s) of ours said again as players came together");
        }
        else if (++_frame % Interval != 0)
            return;
        bool owner = _ownership.Place == place && _ownership.Role == AreaRole.Owner;
        int sent = 0, applied = 0;
        // Our open windows: what changed in one since we last looked goes to the others, cell by cell - a container's,
        // a fire's cooking window, the caravan's storage (the tab it's open on).
        foreach (OpenContainer open in Containers.Open())
        {
            if (open.Window.IsNone || open.Container.IsNone || IsFire(open.Container) || !Shared(open.Container))
                continue;
            Reconcile(KeyOf(open.Container), open);
        }
        if (StashOpen() is { } stash)
            Reconcile(stash.Key, stash.Window);
        foreach (Instance menu in Instances.All(GameObjectId.o_craftingMenu))
        {
            if (menu.IsNone || Instance.Of(menu.Get("parent")) is not { IsNone: false } fire
                || !IsFire(fire) || !Shared(fire))
                continue;
            Reconcile(KeyOf(fire), new OpenContainer(menu));
        }
        // Containers shut here, on screen: what came for them while they were off screen, and the owner's say as it
        // first sees them (one it has opened - one it hasn't is as every game rolls it).
        foreach (Instance container in All())
        {
            if (IsOpen(container))
                continue;
            string key = KeyOf(container);
            if (_unlock.Remove(key))
                TryUnlock(container);
            if (_pending.TryGetValue(key, out var wait))
            {
                _pending[key] = (wait.Json, wait.Stamp, wait.Tries + 1);
                if (Apply(container, wait.Json))
                {
                    _pending.Remove(key);
                    _held[key] = Math.Max(Held(key), wait.Stamp);
                    applied++;
                    _context.Log($"Containers here: {key} took what was waiting for it ({Describe(wait.Json)})");
                }
                else if (wait.Tries + 1 >= TryLimit)
                {
                    _pending.Remove(key);
                    _context.Log($"Containers here: {key} never took what the others had - given up on");
                }
                continue;
            }
            if (owner && _sent.Add(key) && (IsFire(container) || Containers.HasBeenOpened(container)) && ContentsOf(container) is { } contents)
            {
                Send(ChestKind.Contents, key, contents, Session.Everyone, Held(key));
                sent++;
                _context.Log($"Containers here: {key} sent as the place's owner has it ({Describe(contents)})");
            }
        }
        StashWatch();
        if (fresh && sent > 0)
            _context.Log($"Containers here: sent {sent} opened one(s) to the others");
        if (applied > 0)
            _context.Log($"Containers here: {applied} made as the others have them");
    }

    // ---- ours ----

    // Ours just opened: whoever else has it open is told, its window's start is noted, what came for it while it was
    // off screen is taken, and those with it open are asked what's in theirs (what they did to it since it last
    // closed never reached us). A fire's cooking window and the caravan's storage come with their window in hand -
    // they aren't the game's container windows.
    private void Opened(Instance container, OpenContainer? window = null)
    {
        if (_place == null || container.IsNone || !Shared(container))
            return;
        string key = KeyOf(container);
        SendPlain(ChestKind.Opened, key);
        _context.Log($"Containers here: {key} opened here" + (window == null ? "" : " (window in hand)"));
        OpenContainer open = window ?? Containers.Open().FirstOrDefault(o => o.Container.Equals(container));
        if (open.Window.IsNone)
            return;
        var baseline = Base(key);
        baseline.Clear();
        _writer.Remove(key);
        foreach (var (cell, item, _) in WindowItems(open))
            baseline[cell] = (item, default);
        _rolled[key] = baseline.ToDictionary(p => p.Key, p => p.Value.Json);
        if (_pending.Remove(key, out var wait))
        {
            _context.Log($"Containers here: {key} had news waiting from another game, taken as it opens");
            TakeSnapshot(key, wait.Json, "another game");
        }
        if (_inUse.TryGetValue(key, out var users) && users.Count > 0)
        {
            _awaiting.Add(key);
            foreach (int slot in users)
                SendPlain(ChestKind.WindowRequest, key, slot);
        }
    }

    // Before a container opens: if another player here has it open, it stays shut (the game's own code skipped), and
    // we're told who.
    private bool InUseByAnother(Instance container)
    {
        if (_place == null || container.IsNone || !Shared(container)
            || !_inUse.TryGetValue(KeyOf(container), out var holders) || holders.Count == 0)
            return false;
        string who = _session.Players.FirstOrDefault(p => p.Slot == holders.Min())?.Name ?? "Someone";
        Game.CallScript("scr_actionsLogAddMessage", default, $"{who} is looking in it.");
        return true;
    }

    // Ours closed: what's in it now is what our window (or a fire's cooking pot) had - to the others, sent once it can
    // be read and the session carries. What we kept for it - its baseline, our takings, who had set its cells, a
    // window asked for - is done with; but a moment's answers still go out to one opening it as we closed.
    private void Closed(Instance container)
    {
        if (_applying || _place == null || OurPlayer.State()?.Place != _place || !Shared(container))
            return;
        string key = KeyOf(container);
        long stamp = NewStamp();
        _pending.Remove(key);
        _baseline.Remove(key);
        _rolled.Remove(key);
        _takes.Remove(key);
        _writer.Remove(key);
        _awaiting.Remove(key);
        _held[key] = Math.Max(Held(key), stamp);
        _closedAt[key] = Environment.TickCount64;
        _closed.Add((container, stamp));
        SendClosed();
    }

    // Our closed containers' contents, to the others - each once it can be read (never sent empty for not knowing)
    // and the session carries it: till then it's kept, so a blip between reading and saying loses nothing.
    private void SendClosed()
    {
        for (int i = _closed.Count - 1; i >= 0; i--)
        {
            var (container, stamp) = _closed[i];
            if (!container.Exists)
            {
                _closed.RemoveAt(i);
                continue;
            }
            if (ContentsOf(container) is not { } contents || !_session.Connected || !_inSharedWorld())
                continue;
            _closed.RemoveAt(i);
            string key = KeyOf(container);
            _owed[key] = (contents, stamp);
            Send(ChestKind.Closed, key, contents, Session.Everyone, stamp);
            _context.Log($"Containers here: {key} closed, sent ({Describe(contents)})");
        }
    }

    // A fire lit or put out (by us): how it is now, to the others at once.
    private void Lit(Instance fire)
    {
        if (_applying || _place == null || fire.IsNone || OurPlayer.State()?.Place != _place || !Shared(fire) || IsOpen(fire))
            return;
        if (ContentsOf(fire) is { } contents)
        {
            string key = KeyOf(fire);
            long stamp = NewStamp();
            _held[key] = Math.Max(Held(key), stamp);
            Send(ChestKind.Contents, key, contents, Session.Everyone, stamp);
            // (For #28, a fire's light not reaching the others.)
            _context.Log($"{key} {(fire.Get("image_speed").AsReal != 0 ? "lit" : "put out")}: sent");
        }
    }

    // One of our open windows against what we last knew of it: what changed goes to the others. A cell emptied is
    // said with what it held (a taking, or what a swap displaced), so a game that raced us for it can settle; a cell
    // filled - or changed where it stands, the stack grown by a like one put onto it, a look gone by - is said with
    // what it held, then what it holds. What left a cell here is remembered a moment, so two games taking the same
    // item in the same moment can be settled.
    private void Reconcile(string key, OpenContainer open)
    {
        var baseline = Base(key);
        var now = WindowItems(open);
        var ops = new JsonArray();
        foreach (var (cell, json, slot) in now)
        {
            baseline.TryGetValue(cell, out var was);
            if (was.Json == json)
            {
                baseline[cell] = (json, slot);          // (the same item: its slot noted, for a race to be settled by)
                continue;
            }
            if (was.Json != null)
            {
                // (What the cell holds changed - the same item grown by a like one put onto it, a look gone by, or
                // another in its place. It is said as any change is: what it held, then what it holds. An item whose
                // telling fails this pass isn't among the cells at all, so a standing one is never mistaken for one.)
                ops.Add(new JsonObject { ["c"] = cell, ["w"] = JsonNode.Parse(was.Json) });
                Takes(key)[cell] = new Take(was.Slot, was.Json, NameOf(was.Json), Environment.TickCount64);
            }
            baseline[cell] = (json, slot);
            ops.Add(new JsonObject { ["c"] = cell, ["j"] = JsonNode.Parse(json) });
            if (_takes.TryGetValue(key, out var takes))
                takes.Remove(cell);                     // (something is in the cell again: our taking from it is over)
            Writers(key)[cell] = _session.Slot;
        }
        foreach (var (cell, was) in baseline.ToList())
        {
            if (now.Any(n => n.Cell == cell))
                continue;
            if (SlotAt(open, cell) is not null)
                continue;                               // (something still stands in the cell - its telling just failed this pass: the next says)
            baseline.Remove(cell);
            ops.Add(new JsonObject { ["c"] = cell, ["w"] = JsonNode.Parse(was.Json) });
            Writers(key).Remove(cell);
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
        {
            // (not open here: the closing tell will settle what's in it)
            _context.Log($"Containers here: {key} - {from.Name}'s {ops.Count} change(s) came with no window open here, dropped");
            return;
        }
        var baseline = Base(key);
        var writers = Writers(key);
        foreach (JsonObject op in ops.OfType<JsonObject>())
        {
            int cell = op["c"]?.GetValue<int>() ?? -1;
            if (cell < 0)
                continue;
            if (op["j"] is not JsonArray item)          // the cell is empty for them - what it held is said ("w")
            {
                string? was = op["w"]?.ToJsonString();
                if (was != null && _takes.TryGetValue(key, out var mine) && mine.TryGetValue(cell, out Take race)
                    && Environment.TickCount64 - race.At < RaceMs && race.Json == was)
                {
                    mine.Remove(cell);
                    if (_session.Slot > from.Slot)
                        Revert(race, from);             // (both took it: the later slot's copy goes back)
                    continue;
                }
                if (was != null && SlotAt(open, cell) is { } taken && SlotJson(taken.Slot) == was)
                {
                    ItemDestroy(taken.Slot);            // (what they took from the cell is gone here too)
                    baseline.Remove(cell);
                    writers.Remove(cell);
                    _context.Log($"Containers here: {key} cell {cell}: {taken.Name} gone, as {from.Name} took it");
                }
                continue;
            }
            string saved = item.ToJsonString();
            if (SlotAt(open, cell) is { } held && SlotJson(held.Slot) == saved)
            {
                baseline[cell] = (saved, held.Slot);    // (as they have it already)
                continue;
            }
            InventoryItem? there = SlotAt(open, cell);
            if (there is { } standing)
            {
                if (WriterOf(key, cell) < from.Slot)
                    continue;                           // (our word of the cell is the earlier slot's: ours stands)
                // Ours makes way for theirs: another cell of this window, else the pockets, else the ground - it is
                // not destroyed for losing the cell. As it moved, our next look at the window says where it went.
                if (!Relocate(open, key, standing, from.Name, cell))
                    continue;
            }
            if (LoadItem(open, saved, cell))
            {
                // (As it reads back here, not as it was sent: the next look at the window won't see a difference to
                // send again.)
                if (SlotAt(open, cell) is { } made && SlotJson(made.Slot) is { } read)
                    baseline[cell] = (read, made.Slot);
                else
                    baseline[cell] = (saved, default);
                writers[cell] = from.Slot;
                _context.Log($"Containers here: {key} cell {cell}: made {NameOf(item)} as {from.Name} has it");
            }
            else
            {
                // (Nothing came of theirs: ours goes back where it stood, so the window stays as it was - a displaced
                // item of ours would be told to the others as new in another cell, and the cell said empty would have
                // theirs taken for gone: the item in two games' hands, or in neither.)
                if (there is { } wasStanding && SlotAt(open, cell) is null)
                {
                    wasStanding.Slot.Set("owner", open.Window);
                    MoveToCell(wasStanding.Slot, CellAt(open, cell));
                }
                _context.Log($"Containers here: couldn't make {NameOf(item)} as {from.Name} has it");
            }
        }
    }

    // What stands in a cell another game's word wins: it moves aside, as the game's own moves do - another free cell
    // of this window first (what was put in the container stays in it), else the player's pockets, else the ground at
    // their feet. While it moves, the cell it stands in and the one <paramref name="except"/> names say they're taken
    // (the game's search for a free cell would find the old one free again the breath it gives it up, and take the
    // coming one's place besides). False if it couldn't be moved (then the other's word waits for a close to settle).
    private bool Relocate(OpenContainer open, string key, InventoryItem standing, string who, int? except = null)
    {
        Instance old = Instance.Of(standing.Slot.Get("guiParent"));
        Instance coming = except is int cell ? CellAt(open, cell) : default;
        if (!old.IsNone)
            old["itemID"] = -1;
        if (!coming.IsNone)
            coming["itemID"] = -1;
        bool placed = Game.CallScript("scr_inventory_add", default, open.Window, standing.Slot).AsBool;
        if (!placed)
        {
            if (Game.CallScript("scr_inventory_add", default, Inventory.Owner, standing.Slot).AsBool)
                _context.Log($"{standing.Name} and what {who} put in met in one cell of {key} - yours is back in your pockets");
            else
            {
                standing.Slot.Set("forced_drop", true);
                Game.CallBuiltinAs("event_user", standing.Slot, standing.Slot, 15);
                _context.Log($"{standing.Name} and what {who} put in met in one cell of {key} - nowhere to keep yours, dropped at your feet");
            }
        }
        // (The pretence is lifted: the cell it left is empty, for what's coming to it; the one it kept holds it.)
        if (!old.IsNone && old.Exists)
            old["itemID"] = -4;
        if (!coming.IsNone && coming.Exists)
            coming["itemID"] = -4;
        if (placed && CellKey(standing.Slot) is int moved)
        {
            Writers(key)[moved] = _session.Slot;     // (its new cell: our word of it)
            _context.Log($"{standing.Name} made way in {key} for what {who} put in - to another cell of the window");
        }
        return true;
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
    private void TakeSnapshot(string key, string json, string who, int? fromSlot = null)
    {
        try
        {
            TakeSnapshotSafe(key, json, who, fromSlot);
        }
        catch (Exception e)
        {
            _context.Log($"Containers here: {who}'s window for {key} couldn't be taken - {e.Message}");
        }
    }

    private void TakeSnapshotSafe(string key, string json, string who, int? fromSlot)
    {
        if (JsonNode.Parse(json) is not JsonArray items)
            return;
        OpenContainer open = WindowOf(key);
        if (open.Window.IsNone)
            return;
        _context.Log($"Containers here: {key} - taking {who}'s window ({items.Count} item(s))");
        var baseline = Base(key);
        var writers = Writers(key);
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
                if (fromSlot is int said)
                    writers[cell] = said;
            }
            else if (mine.Json != null && !baseline.ContainsKey(cell))
            {
                keep.Add(cell);                          // (our put in it, not yet gone: ours stays)
                _context.Log($"Containers here: {key} cell {cell}: our put stands against {who}'s word, kept");
            }
            else
            {
                load[cell] = item;
                if (mine.Json != null)
                    _context.Log($"Containers here: {key} cell {cell}: {NameOf(item)} here reads otherwise than {who} says - theirs will be made, ours makes way (ours {mine.Json.Length} chars, theirs {item.Length})");
                else if (SlotAt(open, cell) is null)
                    _context.Log($"Containers here: {key} cell {cell}: empty here, {NameOf(item)} will be made as {who} has it");
            }
        }
        int made = 0, gone = 0;
        foreach (var (cell, _, slot) in now)
        {
            if (keep.Contains(cell) || load.ContainsKey(cell) || !baseline.ContainsKey(cell))
                continue;
            if (writers.TryGetValue(cell, out int writer) && writer == _session.Slot)
                continue;                                // (a put of ours here is still on its way to them: ours stays)
            ItemDestroy(slot);                           // theirs no longer has it - gone here too
            baseline.Remove(cell);
            writers.Remove(cell);
            gone++;
            _context.Log($"Containers here: {key} cell {cell}: {new InventoryItem(slot).Name} gone - theirs doesn't have it");
        }
        foreach (var (cell, item) in load)
        {
            InventoryItem? standing = SlotAt(open, cell);
            bool phantom = false;
            if (standing is { } ours)
            {
                // (Ours reading otherwise than theirs is one of two things: a put of ours - ours to keep, moved
                // aside as any window op's is - or a word of ours nobody set: the window's opening word, or what
                // their last word made here, where theirs now reads otherwise - our game tells an item's look in
                // its data where their save keeps it out, so the same items never read alike across the two forms.
                // Such a word is ours to lose: gone, and theirs made - one copy, where meeting words would put two.
                // A put is known by its writer: our slot set the cell last; ours-to-lose by its being the word the
                // cell opened with, or the one their last word left.)
                var mineNow = now.FirstOrDefault(n => n.Cell == cell);
                phantom = mineNow.Json != null && writers.TryGetValue(cell, out int writer) is false
                    && _rolled.TryGetValue(key, out var rolled) && rolled.TryGetValue(cell, out string? was)
                    && was == mineNow.Json;
                if (phantom)
                {
                    ItemDestroy(ours.Slot);
                    baseline.Remove(cell);
                    _context.Log($"Containers here: {key} cell {cell}: {new InventoryItem(ours.Slot).Name} was our word of it, gone as {who}'s stands");
                }
                else
                    Relocate(open, key, ours, who, cell);        // (ours makes way for theirs, as a window op's does)
            }
            if (LoadItem(open, item, cell))
            {
                // (As it reads back here, not as it was sent: the next look at the window won't see a difference to
                // send again.)
                if (SlotAt(open, cell) is { } put && SlotJson(put.Slot) is { } readBack)
                {
                    baseline[cell] = (readBack, put.Slot);
                    // (And what ours lost to stands as the cell's word now: the same items told again read as this -
                    // a phantom again, not a put to keep - so one copy stays one, however often the word comes.)
                    if (phantom)
                        _rolled[key][cell] = readBack;
                }
                else
                {
                    baseline[cell] = (item, default);
                    if (phantom)
                        _rolled[key][cell] = item;
                }
                if (fromSlot is int said)
                    writers[cell] = said;
                made++;
            }
            else if (phantom)
                _rolled[key].Remove(cell);                       // (the cell's word went with ours: nothing stands)
            else
            {
                // (Nothing came of theirs: ours goes back where it stood, so the window stays as it was - a displaced
                // item of ours would be told to the others as new in another cell, and the cell said empty would have
                // theirs taken for gone: the item in two games' hands, or in neither.)
                if (standing is { } wasOurs && SlotAt(open, cell) is null)
                {
                    wasOurs.Slot.Set("owner", open.Window);
                    MoveToCell(wasOurs.Slot, CellAt(open, cell));
                }
                _context.Log($"Containers here: couldn't make an item for {key} as {who} has it");
            }
        }
        if (made + gone > 0)
            _context.Log($"Containers here: {key} set as {who} has it - made {made}, gone {gone}");
    }

    // Another game just opened it and wants what we have: our window if it's open here, else what we closed it with
    // (a moment ago - enough to beat their open by a breath).
    private void AnswerWindow(RemotePlayer to, string key)
    {
        OpenContainer open = WindowOf(key);
        string? json = null;
        if (!open.Window.IsNone)
            json = WindowJson(open);
        else if (_closedAt.TryGetValue(key, out long at) && Environment.TickCount64 - at < AnswerMs)
        {
            if (All().FirstOrDefault(c => KeyOf(c) == key) is { IsNone: false } closed)
                json = ContentsOf(closed);
            else if (StashTabOf(key) is int n)
                json = TabJson(StashList(n));
            if (json == null)
                return;
        }
        else
            return;
        Send(ChestKind.WindowState, key, json, to.Slot);
        _context.Log($"Containers here: {key} answered to {to.Name} ({Describe(json)})");
    }

    // ---- the caravan's storage ----

    // A tab of the caravan's storage, by key and back ("caravan_stash_2" <-> caravanStashDataList2).
    private static string StashKey(int n) => $"caravan_stash_{n}";

    private static int? StashTabOf(string key)
        => key.StartsWith("caravan_stash_", StringComparison.Ordinal)
            && int.TryParse(key["caravan_stash_".Length..], out int n) && n >= 1 && n <= StashTabs.Length
            ? n : null;

    private static DsList? StashList(int n)
        => Game.Global[StashTabs[n - 1]].AsDsList is { Exists: true } list ? list : null;

    // A tab's items, as the others are sent them (null: the tab isn't there to read).
    private static string? TabJson(DsList? list)
    {
        if (list is not { Exists: true } tab)
            return null;
        var items = new JsonArray();
        // (Each item is a list of its own, held in the tab's by id - not nested: read one by one.)
        for (int i = 0; i < tab.Count; i++)
            items.Add(DsList.From(tab[i]) is { Exists: true } item ? item.ToJsonNode() : null);
        return items.ToJsonString();
    }

    // The caravan's storage open here, and the tab it's on (null: it's shut).
    private static (string Key, OpenContainer Window)? StashOpen()
    {
        foreach (Instance window in Instances.All(GameObjectId.o_stash_inventory))
        {
            if (window.IsNone || DsList.From(window.Get("stashList")) is not { } list)
                continue;
            for (int n = 1; n <= StashTabs.Length; n++)
                if (StashList(n) is { } tab && tab.Id == list.Id)
                    return (StashKey(n), new OpenContainer(window));
        }
        return null;
    }

    // The window open on a given tab of the caravan's storage (none: the storage's shut, or it's on another).
    private static Instance StashOpenOn(int n)
    {
        foreach (Instance window in Instances.All(GameObjectId.o_stash_inventory))
            if (!window.IsNone && DsList.From(window.Get("stashList")) is { } list
                && StashList(n) is { } tab && tab.Id == list.Id)
                return window;
        return default;
    }

    // A tab of the caravan's storage just loaded (opened, or another come up): those at it are told, its start is
    // noted, and those with it open are asked what's in theirs (what they did since their last save never reached us).
    private void StashOpened(Instance window)
    {
        if (_applying || _place == null || window.IsNone || OurPlayer.State()?.Place != _place
            || StashTabOn(window) is not (int n and > 0))
            return;
        string key = StashKey(n);
        SendPlain(ChestKind.Opened, key);
        _tabLast[n - 1] = TabJson(StashList(n)) ?? _tabLast[n - 1];
        var baseline = Base(key);
        baseline.Clear();
        _writer.Remove(key);
        foreach (var (cell, item, _) in WindowItems(new OpenContainer(window)))
            baseline[cell] = (item, default);
        // (What the window opened with, as a container's is: another game's word of a cell that reads otherwise
        // than our opening word - the game's save keeps an item's look out of its data, ours carries it - is our
        // phantom to lose, not a put of ours to keep. Without this their word made a second of everything.)
        _rolled[key] = baseline.ToDictionary(p => p.Key, p => p.Value.Json);
        if (_inUse.TryGetValue(key, out var users) && users.Count > 0)
        {
            _awaiting.Add(key);
            foreach (int slot in users)
                SendPlain(ChestKind.WindowRequest, key, slot);
        }
    }

    // A tab of the caravan's storage saved back into its list (the window closed, another tab come up, or the
    // game's own per-turn save of an open one): what it holds now goes to the others, stamped - and is said again
    // as players come together.
    private void StashSaved(Instance window)
    {
        if (_applying || _place == null || window.IsNone || OurPlayer.State()?.Place != _place
            || StashTabOn(window) is not (int n and > 0) || TabJson(StashList(n)) is not { } json
            || json == _tabLast[n - 1])
            return;
        long stamp = NewStamp();
        string key = StashKey(n);
        _held[key] = Math.Max(Held(key), stamp);
        _closedAt[key] = Environment.TickCount64;
        _tabLast[n - 1] = json;
        _owed[key] = (json, stamp);
        Send(ChestKind.Closed, key, json, Session.Everyone, stamp);
    }

    // The caravan's storage changed outside any window we hold - a tab's list against what we last knew it held
    // (the game's per-turn save of an open window, fodder taken for the horses, gold counted out): the change goes
    // to the others, stamped. The window itself is never taken back: its own save is its own word.
    private void StashWatch()
    {
        for (int n = 1; n <= StashTabs.Length; n++)
        {
            if (TabJson(StashList(n)) is not { } json || json == _tabLast[n - 1])
                continue;
            _tabLast[n - 1] = json;
            string key = StashKey(n);
            long stamp = NewStamp();
            _held[key] = Math.Max(Held(key), stamp);
            // (A tab's open window is saved back into its list every turn - the stash window's own upkeep - and
            // that word is the window's: taking it into the window would meet it reading otherwise than our slots
            // do (the game's save keeps an item's look out of its data; our telling of a slot carries it) and put
            // a second copy of everything in. While the window is open it is the truth: what it holds goes to the
            // others as is, and the list follows it at the close, as the game's own does.)
            _owed[key] = (json, stamp);
            Send(ChestKind.Closed, key, json, Session.Everyone, stamp);
            _context.Log($"{key} changed outside its window: sent");
        }
    }

    // News of a tab of the caravan's storage: ours made the same - into our window if it's open on that tab (what we
    // did while it was coming stays ours, as a container's window's is), else into its list. Only news newer than what
    // we hold of the tab changes it.
    private void ReceiveStash(string key, int n, long stamp, string json, RemotePlayer from)
    {
        if (WindowOf(key) is { Window.IsNone: false })
        {
            TakeSnapshot(key, json, from.Name, from.Slot);
            _held[key] = Math.Max(Held(key), stamp);
            return;
        }
        if (StashList(n) is not { } list || DsList.FromJson(json) is not { } given)
            return;
        try
        {
            list.AssignFrom(given);
        }
        finally { given.Destroy(); }
        _held[key] = Math.Max(Held(key), stamp);
        // (As the list reads back, not as it was sent: a copy that reads otherwise than its telling would stand
        // here as a change of its own and be sent back - the same news for ever between us.)
        _tabLast[n - 1] = TabJson(list) ?? json;
        _context.Log($"{key} made as {from.Name} has it");
    }

    // Which of the caravan's storage's tabs a window of it is on (0: it isn't on any).
    private static int StashTabOn(Instance window)
    {
        if (window.IsNone || DsList.From(window.Get("stashList")) is not { } list)
            return 0;
        for (int n = 1; n <= StashTabs.Length; n++)
            if (StashList(n) is { } tab && tab.Id == list.Id)
                return n;
        return 0;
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

    // What came for a container, made true in it - a fire as another game has it (its pot's contents, its look, lit
    // or out), or the rest as the game sets a container's contents. False with nothing changed: open, not a
    // container, or the news isn't items.
    private bool Apply(Instance container, string json)
    {
        _applying = true;
        try
        {
            if (IsFire(container))
                return ApplyFire(container, json);
            if (!Containers.SetContents(container, json))
            {
                _context.Log($"Containers here: couldn't make {KeyOf(container)} as the others have it");
                return false;
            }
            return true;
        }
        finally { _applying = false; }
    }

    // A fire as another game has it: its pot's contents, its look (the pot there or not), lit or out.
    private bool ApplyFire(Instance fire, string json)
    {
        if (JsonNode.Parse(json) is not JsonObject state || state["items"] is not JsonArray items
            || !Containers.SetContents(fire, items.ToJsonString()))
        {
            _context.Log($"Containers here: couldn't make {KeyOf(fire)} as the others have it");
            return false;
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
        return true;
    }

    // ---- network ----

    private void Send(ChestKind kind, string key, string json, int to = Session.Everyone, long stamp = 0)
        => _session.Send(new ChestPacket(_place!, key, kind, stamp, JoinCompression.Compress(json)), to);

    // News with nothing in it to take: that one's open, or asking for what's in another's.
    private void SendPlain(ChestKind kind, string key, int to = Session.Everyone)
        => _session.Send(new ChestPacket(_place!, key, kind, 0, Array.Empty<byte>()), to);

    // Another player opened it: a lock it still has here goes (is_lock, as a picked or keyed lock leaves it - as
    // EntranceLocks does for buildings).
    private void TryUnlock(Instance container)
    {
        GmValue lockValue = container.Get("is_lock");
        // (One without is_lock has no lock to undo. A number as placed in the room - o_chest's is 1 - and a bool
        // once the game has unlocked it itself.)
        if (lockValue.Kind is GmKind.Real or GmKind.Bool && lockValue.AsBool)
        {
            container["is_lock"] = 0;
            _context.Log($"Containers here: {KeyOf(container)} unlocked, as another player opened it");
        }
    }

    private void Receive(RemotePlayer from, ChestPacket packet)
    {
        if (!Gm.InGame || Rooms.IsChanging || OurPlayer.State()?.Place != packet.Place)
            return;
        if (packet.Data.Length > 0 && packet.Kind is ChestKind.Closed or ChestKind.Contents or ChestKind.WindowState)
            _context.Log($"Containers here: {packet.Key} {packet.Kind} from {from.Name}, stamp {packet.Stamp} (held {Held(packet.Key)})");
        // (Opened, closed or said by another: it's unlocked in their game - so in ours. The owner's Contents: it
        // has opened it, so the same.)
        _unlock.Add(packet.Key);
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
                    TakeSnapshot(packet.Key, JoinCompression.Decompress(packet.Data), from.Name, from.Slot);
                else
                    _context.Log($"Containers here: {packet.Key} - {from.Name}'s window state came unwanted, dropped");
                return;
            case ChestKind.Window:
                ApplyWindowOps(packet.Key, JoinCompression.Decompress(packet.Data), from);
                return;
        }
        // Closed (theirs no longer), or the owner's as it is: ours made the same - now, if it's on screen and shut
        // here; else when it is. One open here takes a closer's state into its window instead (their closing is
        // newer than what our window was rolled from); the owner's say is of its loot_list, older than a live window.
        // Only news newer than what we hold of the container changes it - the last to close it decides, the same way
        // in every game; the owner's word with no stamp stands only where nothing is held at all.
        if (packet.Kind == ChestKind.Closed && Use(packet.Key) is { } users && users.Remove(from.Slot) && users.Count == 0)
            _inUse.Remove(packet.Key);
        if (packet.Data.Length == 0 || !Newer(packet.Key, packet.Stamp))
        {
            if (packet.Data.Length > 0)
                _context.Log($"Containers here: {packet.Key} {packet.Kind} from {from.Name} is no newer than what we hold, skipped");
            return;
        }
        string json = JoinCompression.Decompress(packet.Data);
        if (StashTabOf(packet.Key) is int tab)
        {
            ReceiveStash(packet.Key, tab, packet.Stamp, json, from);
            return;
        }
        Instance found = All().FirstOrDefault(c => KeyOf(c) == packet.Key);
        if (found.IsNone)
        {
            Keep(packet.Key, json, packet.Stamp);
            return;
        }
        if (IsOpen(found) && !IsFire(found))
        {
            if (packet.Kind == ChestKind.Closed)
            {
                _context.Log($"Containers here: {packet.Key} is open here - {from.Name}'s close taken into the window");
                TakeSnapshot(packet.Key, json, from.Name, from.Slot);
            }
            _held[packet.Key] = Math.Max(Held(packet.Key), packet.Stamp);
            return;
        }
        if (Apply(found, json))
        {
            _held[packet.Key] = Math.Max(Held(packet.Key), packet.Stamp);
            _context.Log($"Containers here: {packet.Key} made as {from.Name} has it ({Describe(json)})");
        }
        else
            Keep(packet.Key, json, packet.Stamp);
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

    // How new a piece of news of ours is: our high-water upped, the wall clock the floor - so what we do stands newer
    // than what went before it, however the game was shut and opened again. The slot sits in the last bits, so two
    // games writing the same breath apart still order the same way in every game.
    private long NewStamp()
    {
        _stamp = Math.Max(_stamp, DateTime.UtcNow.Ticks) + 1;
        return (_stamp & ~0xF) | (long)(_session.Slot & 0xF);
    }

    // Whether news this new may change what we hold of a container: only if it's newer than what we've taken of it.
    // The owner's word with no stamp (0) stands only where we hold no news at all.
    private bool Newer(string key, long stamp)
        => stamp > 0 ? stamp > Held(key) : !_held.ContainsKey(key);

    private long Held(string key)
        => _held.TryGetValue(key, out long held) ? held : 0;

    // Who last set a cell of an open window here - a game's slot: ours for what we did, theirs for what came from
    // them. A change made against stale news (the cell holds what its sender never saw) is settled by these: whoever's
    // slot is the earlier keeps their word of the cell, the same in every game.
    private Dictionary<int, int> Writers(string key)
    {
        if (!_writer.TryGetValue(key, out var writers))
            _writer[key] = writers = new Dictionary<int, int>();
        return writers;
    }

    private int WriterOf(string key, int cell)
        => Writers(key).TryGetValue(cell, out int slot) ? slot : _session.Slot;

    // News waiting for its container (off screen, or it wouldn't take): the newest of what's waiting is the one kept.
    private void Keep(string key, string json, long stamp)
    {
        if (_pending.TryGetValue(key, out var was) && was.Stamp >= stamp)
            return;
        _pending[key] = (json, stamp, 0);
        _context.Log($"Containers here: {key} has no container here to take the news yet - kept ({Describe(json)})");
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

    // The window of a container open here (none: it isn't) - a container's own, or a fire's cooking window, or the
    // caravan's storage open on that tab.
    private static OpenContainer WindowOf(string key)
    {
        foreach (OpenContainer open in Containers.Open())
            if (!open.Container.IsNone && KeyOf(open.Container) == key)
                return open;
        foreach (Instance menu in Instances.All(GameObjectId.o_craftingMenu))
            if (!menu.IsNone && Instance.Of(menu.Get("parent")) is { IsNone: false } fire && IsFire(fire)
                && KeyOf(fire) == key)
                return new OpenContainer(menu);
        if (StashTabOf(key) is int n && StashOpenOn(n) is { IsNone: false } window)
            return new OpenContainer(window);
        return default;
    }

    // An open window's items, cell by cell: the cell (where the item lies, as the game addresses its cells), the item
    // as the game saves one, and the slot itself. One without a savable data map (being made or taken apart) or
    // without a cell just now (being made, dragged) left out.
    private static List<(int Cell, string Json, Instance Slot)> WindowItems(OpenContainer open)
    {
        var items = new List<(int, string, Instance)>();
        foreach (InventoryItem item in open.Items())
        {
            if (!item.Slot.Exists || CellKey(item.Slot) is not int cell || SlotJson(item.Slot) is not { } json)
                continue;
            items.Add((cell, json, item.Slot));
        }
        return items;
    }

    // The item in a window's cell (none: the cell is empty).
    private static InventoryItem? SlotAt(OpenContainer open, int cell)
    {
        foreach (InventoryItem item in open.Items())
            if (item.Slot.Exists && CellKey(item.Slot) == cell)
                return item;
        return null;
    }

    // Where an item lies in the window (or the pockets) that holds it, as the game addresses its cells: its cell's
    // container (its place among the holder's containers) and its place in that container - the same two numbers the
    // game saves with an item (scr_save_item's entry) and lays it back with (scr_loadContainerContent's attach). One
    // number here: the container in the high places, the cell in the low - the same in every game, which build a
    // window alike. Null when the item is in no cell just now.
    private static int? CellKey(Instance slot)
    {
        int container = CellContainer(slot), index = CellIndex(slot);
        return container >= 0 && index >= 0 ? container * 1024 + index : null;
    }

    // An item's cell's container - the cell's holder's place among its window's containers (the game's
    // scr_inventory_cell_get_container_index) - or -4 if the item is in no cell.
    private static int CellContainer(Instance slot)
    {
        Instance cell = Instance.Of(slot.Get("guiParent"));
        if (cell.IsNone)
            return -4;
        Instance container = Instance.Of(cell.Get("guiParent"));
        return container.IsNone ? -4 : container.Get("index").AsInt;
    }

    // An item's place in its cell's container (the game's scr_inventory_cell_get_index) - or -4 if it's in no cell.
    private static int CellIndex(Instance slot)
    {
        Instance cell = Instance.Of(slot.Get("guiParent"));
        return cell.IsNone ? -4 : cell.Get("index").AsInt;
    }

    // The cell of a window that a cell key names (none: the window has no such cell) - found as the game finds one
    // (scr_inventory_container_get_cell_by_index): the cells' holder's list of containers, then the container's list
    // of cells.
    private static Instance CellAt(OpenContainer open, int cell)
    {
        int container = Math.DivRem(cell, 1024, out int index);
        Instance cells = Instance.Of(open.Window.Get("itemsContainer"));
        if (cells.IsNone || DsList.From(cells.Get("guiChildrenList")) is not { } holders)
            return default;
        GmValue holder = holders[container];
        if (holder.Kind != GmKind.Real || holder.AsReal < 0)
            return default;
        Instance held = Instance.Of(holder);
        if (held.IsNone || DsList.From(held.Get("guiChildrenList")) is not { } list)
            return default;
        GmValue found = list[index];
        return found.Kind == GmKind.Real && found.AsReal >= 0 ? Instance.Of(found) : default;
    }

    // Moves an item into a cell of the holder that has it, as the game's own moves do (its cell given up first, the
    // cell told of it after): scr_inventory_change_item's way.
    private static void MoveToCell(Instance slot, Instance cell)
    {
        if (slot.IsNone || cell.IsNone)
            return;
        Game.CallScript("scr_item_cells_update", default, slot, false);
        Game.CallScript("scr_item_attach_to_cell", default, slot, cell);
    }

    // An item slot saved as the game saves one (scr_save_item_single's entry: its name, its data, where it lay, its
    // charge and stack), to go to another game and back; null if its data map is gone (a slot being made or taken
    // apart). The entry and the data copy in it are read and let go. Where it lay is its cell's container and its
    // place in it, as the game's own save of a window has them - so the other game lays it back where it stood.
    private static string? SlotJson(Instance slot)
    {
        GmValue data = slot.Get("data");
        if (data.IsUndefined || !Game.CallBuiltin("ds_exists", data, 1).AsBool)
            return null;
        GmValue clone = Game.CallScript("ds_map_clone", default, data);
        // (The look goes in the data as well: the game's own loads read it back out of there - a made item's alarm
        // does - so a made item takes the look it was told, not one of its own, and this telling of the item says
        // what another telling of it says.)
        GmValue look = slot.Get("i_index");
        if (look.Kind == GmKind.Real)
            Game.CallBuiltin("ds_map_replace", clone, "i_index", look);
        // (Named as the game's own save names one (scr_save_item): a kind that is its own object, by the object's
        // name - the loader resolves that again (asset_get_index); only the one bare o_inv_slot item, whose kind the
        // data carries, by the idName in it. The idName of a kinded item ("map_osbrook") names no object: the loader
        // would take it for a weapon's key, and nothing would be made of the telling.)
        int objectIndex = slot.Get("object_index").AsInt;
        GmValue id = Game.CallBuiltin("ds_map_find_value", clone, "idName");
        string name = objectIndex == (int)GameObjectId.o_inv_slot && id.Kind == GmKind.String && id.AsString.Length > 0
            ? id.AsString
            : Gm.ObjectGetName(objectIndex);
        GmValue saved = Game.CallScript("scr_save_item_single", default, name, clone, CellContainer(slot),
            CellIndex(slot), slot.Get("i_index"), slot.Get("charge"), slot.Get("stack"), false, false, "N/A");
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
    // loading of a container's saved items (scr_loadContainerContent) does the making and the placing - as the
    // game's opening of a container does; where it fell back to the first free cell (the saved place naming no cell
    // here), the item is moved to the cell the change named. What the container's own loader forgets, and the
    // game's loading of a player remembers (scr_load_player), is put back after: the uses left in the item (its
    // charge) and the helm's visor tell. Without them a made item never reads back as what was sent - the two
    // games' words for the cell would never settle, and each full telling of the window would have both remade
    // again. The item's data itself comes as it was sent and stays as it came - writing in it would make a made
    // item read otherwise than it was sent wherever its kind keeps no such thing in its data. False if nothing of
    // the item lived (the game's own alarm can take a made item apart): the cell is left as it was, not remembered
    // as what was sent.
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
            bool made = false;
            foreach (InventoryItem standing in open.Items())
            {
                if (before.Contains(standing.Slot))
                    continue;
                GmValue data = standing.Slot.Get("data");
                if (data.IsUndefined || !Game.CallBuiltin("ds_exists", data, 1).AsBool)
                    continue;                           // (a slot being taken apart: the next look says what it holds)
                made = true;
                if (item.Count > 5)
                    standing.Slot.Set("charge", item[5]);   // (the data came as it was sent, and stays as it came: writing
                                                            // the charge in it too would make a made item read otherwise
                                                            // than it was sent wherever its kind keeps no charge in its
                                                            // data - a bottle - and the two words would never settle)
                GmValue shift = Game.CallBuiltin("ds_map_find_value", data, "index_shift");
                standing.Slot.Set("i_index_shift", shift.IsUndefined ? 0 : shift);
                if (CellKey(standing.Slot) != cell)
                    MoveToCell(standing.Slot, CellAt(open, cell));    // (the loader's fallback put it elsewhere: to its cell)
            }
            return made;                                // (false: nothing of it lived - the game's own alarm can take a made
                                                        // item apart. Then the cell is left as it was, not remembered as
                                                        // what was sent: that would have the other game's copy taken for
                                                        // gone the next look said the cell empty.)
        }
        finally { batch.Destroy(); }
    }

    // An item slot taken away as the game does (its own leaving first - taken off, if it was on).
    private static void ItemDestroy(Instance slot)
        => Game.CallScript("scr_item_destroy", default, slot, true);

    // A saved item's cell in the window it was saved from: its container and its place in it, as the game's save of
    // a window has them (one number here: the container in the high places, the cell in the low); null where it has
    // none (saved from the pockets, or by an older telling).
    private static int? ItemCell(JsonArray item)
        => item.Count > 3 && item[2] is { } container && container.GetValueKind() == JsonValueKind.Number
            && item[3] is { } index && index.GetValueKind() == JsonValueKind.Number
            && container.GetValue<int>() >= 0 && index.GetValue<int>() >= 0
            ? container.GetValue<int>() * 1024 + index.GetValue<int>() : null;

    // A contents telling in short, for the log: how many items, and each as "name x stack @ container.cell".
    private static string Describe(string json)
    {
        try
        {
            JsonNode? node = JsonNode.Parse(json);
            if (node is JsonObject wrapped && wrapped["items"] is JsonArray fire)
                node = fire;                            // (a fire's telling wraps its items)
            if (node is not JsonArray items)
                return "no items";
            var words = new List<string>();
            foreach (JsonNode? entry in items)
            {
                if (entry is not JsonArray item || item.Count == 0)
                {
                    words.Add("?");
                    continue;
                }
                int stack = item.Count > 6 && item[6]?.GetValueKind() == JsonValueKind.Number ? item[6]!.GetValue<int>() : 1;
                int? cell = ItemCell(item);
                words.Add($"{NameOf(item)} x{stack} @{(cell is int c ? $"{c / 1024}.{c % 1024}" : "-")}");
            }
            return $"{items.Count} item(s): {string.Join(", ", words)}";
        }
        catch (Exception)
        {
            return "unreadable items";
        }
    }

    // A saved item's name (its entry's first value, the game's save of it).
    private static string NameOf(JsonArray item)
        => item.Count > 0 && item[0]?.GetValueKind() == JsonValueKind.String ? item[0]!.GetValue<string>() : "";

    private static string NameOf(string json)
        => JsonNode.Parse(json) is JsonArray item ? NameOf(item) : "";
}
