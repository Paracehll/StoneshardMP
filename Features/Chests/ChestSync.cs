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
// - One roll of a dungeon chest's loot: the roll reads the floor counter (scr_loot_from_tables), which is each
//   game's own, so two games' first rolls of one chest disagree - each player carrying their own roll away is the
//   loot in two. A follower's first open of one nobody has opened is stopped and asks the place's owner to roll it
//   (RollRequest); the owner rolls it as the game does (the seed of the container's place in the world, the loot
//   script under it) and says so, the asker's chest takes the word and opens in their hands. Any word that fills a
//   chest waiting for its roll opens it; one the owner never answers opens here after a moment, as the game does
//   alone. (In areas the roll comes from the tile's containersSeed - the same in every game - and opens as ever.)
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
// container in the world) - is windows too: many may have it open at once, under a key a tab (caravan_stash_1 and
// on). A tab is the host's. A client says only what it changed (cells emptied and filled, numbered with a "seq"),
// to the host alone; the host merges that into its window of the tab, or its list where it has none (StashMerge),
// answers the sender (the seq heard; any taking of a thing already gone, to be taken back off the player; any put
// there was no room for), and says the tab whole to everyone. A client takes the host's word over its window and
// list, but not while a change of its own is still unanswered: that word was made without it. The host never sends
// cell changes of a tab, only the tab whole. A client's autosort on a tab asks the host to sort it (SortRequest).
public sealed class ChestSync
{
    // (Every this many frames. How long, in ms, a race for an item is reckoned in, how long a game answers
    // "what's in yours" after it closed it itself - enough to beat the opener's ask by a breath - and how many
    // tries a container on screen gets at taking what's waiting for it before it's given up on.)
    private const int Interval = 6;
    private const int RaceMs = 2000;
    private const int AnswerMs = 2000;
    private const int TryLimit = 5;
    // How long, in ms, a client waits on the host's answer to a change of a tab before taking its word regardless.
    private const int AckMs = 5000;
    // How long, in ms, a client's tab just loaded must stand before what's in it counts as its start, and the most it
    // is waited for. The game finishes making a loaded item after the load itself.
    private const int SettleMs = 300;
    private const int SettleLimitMs = 2000;
    // How long a chest waits for the place's owner to roll its loot before opening it here after all, and how far
    // from the player a chest still opens itself when the roll it asked for arrives.
    private const int RollWaitMs = 4000;
    private const double RollOpenReach = 160;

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
    // A dungeon chest we asked the place's owner to roll (a first open of one nobody has opened), and when we asked:
    // our game's open is skipped while we wait - no roll of ours, no window. A chest answered is opened (near the
    // player, from _rollOpen); one the owner never answers is given up on and opens here as the game does alone.
    private readonly Dictionary<string, long> _rollAsked = new();
    private readonly List<string> _rollOpen = new();
    // (A window of a tab of the caravan's storage made for a moment - a sort asked of the host - while it stands:
    // its loading and saving are no one's holding of the storage, and say nothing of it.)
    private bool _transientStash;
    // The tabs of the caravan's storage we said we hold - ours to give up, whatever becomes of the window that
    // held them (its closing code may be done with it - destroyed, its lists cleared - before we're told of the
    // shutting: what we hold is ours to say, not the window's to be asked).
    private readonly HashSet<int> _stashHeld = new();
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
    // When the host last said every tab's word anew, changed or no (the snapshots made straight for whatever
    // saying a game missed).
    private long _stashSaidAllAt;
    // Containers we've closed whose contents haven't gone yet (read once they can be, sent once the session carries).
    private readonly List<(Instance Container, long Stamp)> _closed = new();
    // How high our stamps have gone: the wall clock's the floor, so what we do after the game has been shut and
    // opened again stands newer than what went before it.
    private long _stamp;
    private bool _applying;
    // A client's changes of the storage's tabs: their numbering (never restarted, so an old answer matches nothing),
    // each tab's last one still unanswered, and what each took, kept till answered.
    private long _seq;
    // A client's tabs just loaded and not yet settled: since when, how they last read, and the host's word waiting.
    private readonly Dictionary<string, (long Since, string Read, string? Word)> _settling = new();
    private readonly Dictionary<string, (long Seq, long At)> _unanswered = new();
    private readonly Dictionary<(long Seq, int Cell), Take> _asked = new();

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
        // player has open (the mutex lock, the host's word), and in a dungeon not one nobody has opened - that
        // first roll is the place owner's to make (RollBeforeOpen). The containers whose opening is their own user
        // event 3: the two kinds (c_container - barrels, tombs, corpses...; c_abstract_chest - chests), and those
        // of theirs with their own that doesn't call their kind's (their own loot).
        foreach (string obj in OpenEvents)
            context.OnCode($"gml_Object_{obj}_Other_13",
                before: (container, _) => (_containerMutex() && InUseByAnother(container)) || RollBeforeOpen(container));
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
        // (Before the save too: what changed since our last look is said while the window still holds it.)
        context.OnCode("gml_Object_o_stash_inventory_Other_13",
            before: (window, _) =>
            {
                FlushStash(window);
                return false;
            },
            after: (window, _) => StashSaved(window));
        // The caravan's storage's window shut here (its right frame's close, and the left's it inherits): the
        // holding given up - plainly, without contents, for the words of its saves carry them and say nothing of
        // who holds it.
        context.OnCode("gml_Object_o_stash_inventory_right_Other_12", after: (window, _) => StashShut(window));
        context.OnCode("gml_Object_o_stash_inventory_Other_12", after: (window, _) => StashShut(window));
        // The caravan's storage asked for: another player looking in any of its tabs keeps it shut here, as the
        // containers are kept - the storage is one, whatever tab it's turned to.
        context.OnCode("gml_Object_o_caravan_stash_Other_10",
            before: (stash, _) => _containerMutex() && StashInUseByAnother());
        // The autosort button's press (its user event 0 does the sorting): on a client in a shared world, a press on
        // the caravan storage's button asks the host to sort the tab and takes its word back - the client's own game
        // never sorts the shared tab (its own sorted word of it would be taken against the host's window, and made a
        // second of what the host has). On the host, the press sorts the window as the game does - and where the
        // game's own run of it reached nothing (a guard of its own, the tab switched under it), the sort is said
        // again here, so the host's word of the tab is ever the sorted one. See SortPressed, SortRan.
        context.OnCode("gml_Object_o_autosorting_Other_10",
            before: (button, _) => SortPressed(button),
            after: (button, _) => SortRan(button));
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
        _stashHeld.Clear();
        _closedAt.Clear();
        _closed.Clear();
        _unanswered.Clear();
        _asked.Clear();
        _settling.Clear();
        _rollAsked.Clear();
        _rollOpen.Clear();
        for (int i = 0; i < _tabLast.Length; i++)
            _tabLast[i] = "";
    }

    public void Tick()
    {
        // (Who's gone says nothing of giving a container up: their holding is dropped, or it would keep everyone
        // out of it for good.)
        foreach (var holders in _inUse.Values)
            holders.RemoveWhere(slot => slot != _session.Slot && _session.Players.All(p => p.Slot != slot));
        foreach (string key in _inUse.Where(u => u.Value.Count == 0).Select(u => u.Key).ToArray())
            _inUse.Remove(key);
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
        RollAskedTick();
        string others = string.Join(",", here);
        bool fresh = place != _place || others != _others;
        if (fresh)
        {
            if (place != _place)
            {
                _pending.Clear();
                _unlock.Clear();
                // (What we closed or hold of the last place's containers is not this one's: a key is only an
                // object and a position, and another place may well have the same.)
                _owed.Clear();
                _held.Clear();
                _rollAsked.Clear();
                _rollOpen.Clear();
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
                    if (_rollAsked.Remove(key))
                        _rollOpen.Add(key);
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
        RollOpenTick();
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
        foreach (var (cell, item, slot) in WindowItems(open))
            baseline[cell] = (item, slot);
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

    // Before a container opens in a dungeon we share: if nobody has opened it yet - no one at it, no news of it held,
    // the game itself never has - its first roll is the place owner's to make, not ours: the roll reads the floor
    // counter (scr_loot_from_tables), which is each game's own, so our roll would be a loot of our own where one
    // shared roll ought to be. The game's own open is skipped (no roll, no window) while the owner is asked
    // (RollRequest); its word fills the container and it opens (RollOpenTick), or after a while it opens here and
    // rolls as the game does alone. True skips the game's own code.
    private bool RollBeforeOpen(Instance container)
    {
        if (_applying || _place == null || container.IsNone || !Shared(container) || IsFire(container)
            || _ownership.Role != AreaRole.Follower || Game.Global["floor_counter"].AsReal <= 0)
            return false;
        string key = KeyOf(container);
        if (_rollAsked.ContainsKey(key))
            return true;                                // (the owner's word is on its way: it stays shut a moment)
        if (Containers.HasBeenOpened(container) || _held.ContainsKey(key) || _pending.ContainsKey(key)
            || _awaiting.Contains(key) || (_inUse.TryGetValue(key, out var users) && users.Count > 0))
            return false;                               // (its loot is known already, or someone's at it)
        _rollAsked[key] = Environment.TickCount64;
        SendPlain(ChestKind.RollRequest, key, _ownership.Owner);
        Game.CallScript("scr_actionsLogAddMessage", default, "Its loot is being rolled by the one who runs this place...");
        _context.Log($"Containers here: {key} - first open asks the place's owner to roll its loot");
        return true;
    }

    // A roll we asked for that the owner never answered (it left, or doesn't run the place any more): given up on -
    // the next click opens the container here, and the game rolls it as it does alone.
    private void RollAskedTick()
    {
        if (_rollAsked.Count == 0)
            return;
        long now = Environment.TickCount64;
        foreach (string key in _rollAsked.Where(kv => now - kv.Value >= RollWaitMs).Select(kv => kv.Key).ToList())
        {
            _rollAsked.Remove(key);
            _context.Log($"Containers here: {key} - the place's owner never said what it rolled; it opens here");
        }
    }

    // A follower's first open of one nobody has opened: our roll is the word. Rolled as the game rolls it (the seed
    // of the container's place in the world, the loot script under it), the container counting as opened here from
    // then on - its word goes to everyone as any opened one's - and the asker answered at once. One already at our
    // hand (open here, or rolled) is said as it is.
    private void RollAsked(RemotePlayer from, string key)
    {
        Instance container = All().FirstOrDefault(c => KeyOf(c) == key);
        if (container.IsNone)
        {
            _context.Log($"Containers here: {key} - {from.Name} asked for its loot rolled, but there is none here");
            return;
        }
        if (IsOpen(container))
        {
            OpenContainer open = WindowOf(key);
            if (!open.Window.IsNone)
            {
                Send(ChestKind.Contents, key, WindowJson(open), from.Slot, NewStamp());
                _context.Log($"Containers here: {key} answered to {from.Name} as our window of it stands");
            }
            return;
        }
        if (!Containers.HasBeenOpened(container))
        {
            _applying = true;
            try
            {
                // (A word for it waits here already - said by a game that rolled it before us: that word is the
                // roll, taken now so it is what's answered.)
                if (_pending.Remove(key, out var wait) && Apply(container, wait.Json))
                    _held[key] = Math.Max(Held(key), wait.Stamp);
                else if (DsList.From(container.Get("loot_list")) is not { Count: > 0 })
                {
                    RollLoot(container);
                    if (Containers.ContentsJson(container) is { } rolled && Containers.SetContents(container, rolled))
                        _context.Log($"Containers here: {key} rolled here, as {from.Name} asked");
                    else
                    {
                        // (It wouldn't take its own rolled word - so it can't stand here as opened, and our next
                        // open would roll it a second time over what's in it: the roll is taken back, and the asker
                        // waits for a word like any other.)
                        Game.CallBuiltin("ds_list_clear", container.Get("loot_list"));
                        _context.Log($"Containers here: {key} - rolled here but it wouldn't take; not answered");
                        return;
                    }
                }
            }
            finally { _applying = false; }
        }
        if (ContentsOf(container) is { } contents)
        {
            Send(ChestKind.Contents, key, contents, from.Slot, Held(key));
            _context.Log($"Containers here: {key} answered to {from.Name} ({Describe(contents)})");
        }
    }

    // The game's own first-open roll of a container (its user event 3's): the seed of its place in the world
    // (scr_containerGenerateSeed), the loot script run under it, the game's random freed after.
    private static void RollLoot(Instance container)
    {
        Game.CallBuiltin("random_set_seed",
            Game.CallScript("scr_containerGenerateSeed", default, container.Get("grid_y"), container.Get("grid_x")));
        Game.CallBuiltin("script_execute", container.Get("loot_script"), container.Get("loot_script_key"),
            container.Get("loot_script_tier"));
        Game.CallBuiltin("randomize");
    }

    // The word for a roll we asked for has filled the container: opened as the player's click meant to - the game's
    // own open, which sees it opened and lays the rolled loot out - near them, and only once.
    private void RollOpenTick()
    {
        if (_rollOpen.Count == 0)
            return;
        foreach (string key in _rollOpen.ToList())
        {
            _rollOpen.Remove(key);
            Instance container = All().FirstOrDefault(c => KeyOf(c) == key);
            if (container.IsNone || IsOpen(container))
                continue;
            if (OurPlayer.Instance is not { IsNone: false } player
                || Math.Sqrt(Math.Pow(player.Get("x").AsReal - container.Get("x").AsReal, 2)
                    + Math.Pow(player.Get("y").AsReal - container.Get("y").AsReal, 2)) > RollOpenReach)
                continue;                               // (far away now: the next click opens it, rolled already)
            _context.Log($"Containers here: {key} opened, as the place's owner rolled it");
            Game.CallBuiltinAs("event_user", container, container, 3);
        }
    }

    // Before the caravan's storage is asked for: if another player has any of its tabs open, it stays shut here (the
    // press skipped - no window of it made at all), and we're told who. The storage is one: a tab held keeps all of
    // it, and no second window of it stands anywhere while one does.
    private bool StashInUseByAnother()
    {
        if (_place == null)
            return false;
        for (int n = 1; n <= StashTabs.Length; n++)
        {
            if (!_inUse.TryGetValue(StashKey(n), out var holders) || holders.Count == 0)
                continue;
            string who = _session.Players.FirstOrDefault(p => p.Slot == holders.Min())?.Name ?? "Someone";
            Game.CallScript("scr_actionsLogAddMessage", default, $"{who} is looking in it.");
            return true;
        }
        return false;
    }

    // The caravan's storage's window shut here: the holding is given up, plainly - its saves' words carry contents
    // (a close's as much as a tab switch's or the game's own keeping of an open one) and say nothing of who holds it,
    // so the giving-up goes without them. What we said we hold is what we give up: the window itself may be gone
    // before its closing code is done - destroyed, its lists cleared - and is not asked what it held. (A close the
    // game skipped - a window never really open - gives up nothing: we said we held nothing.)
    private void StashShut(Instance window)
    {
        if (_applying || _place == null || OurPlayer.State()?.Place != _place)
            return;
        foreach (int n in _stashHeld)
        {
            string key = StashKey(n);
            _context.Log($"{key} shut: list has {Describe(TabJson(StashList(n)) ?? "null")}");
            _baseline.Remove(key);
            _rolled.Remove(key);
            _settling.Remove(key);
            SendPlain(ChestKind.Closed, key);
        }
        _stashHeld.Clear();
    }

    // The caravan storage's word asked of the host anew, and taken over: a client's way to set its snapshot of a
    // tab - or all four of them - straight, when what it reads reads awry. The host's word is the tab: this game's
    // list of it is made the host's, whatever it had kept, and its window open on the tab stands as it says, cell
    // for cell. (The host's word of the tab is its own: nothing to ask.)
    public void SyncStash()
    {
        for (int n = 1; n <= StashTabs.Length; n++)
            SyncStash(n);
    }

    public void SyncStash(int n)
    {
        if (_session.Slot == 0 || n < 1 || n > StashTabs.Length || _place == null || !_session.Connected)
            return;
        string key = StashKey(n);
        _awaiting.Add(key);
        SendPlain(ChestKind.WindowRequest, key, 0);
        _context.Log($"Containers here: {key} - the host's word of the tab asked anew");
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
        // (A window we never noted the start of - open before we came together with anyone: what's in it was not
        // just put there. Noted now, said from the next change on.)
        if (!_baseline.ContainsKey(key))
        {
            var start = Base(key);
            foreach (var (cell, json, slot) in WindowItems(open))
                start[cell] = (json, slot);
            return;
        }
        // (A tab still being made says nothing: told as it is now, it would read as all newly put in.)
        if (_settling.ContainsKey(key))
        {
            Settle(key, open);
            return;
        }
        var baseline = Base(key);
        var now = WindowItems(open);
        // (A tab's window reading empty all at once, with nothing it held gone to our pockets, is the window being
        // taken apart, not a taking: said, it would empty the tab.)
        if (StashTabOf(key) != null && now.Count == 0 && baseline.Count > 1 && !open.Items().Any(i => i.Slot.Exists)
            && !baseline.Values.Any(b => b.Slot.Exists && Instance.Of(b.Slot.Get("owner")).Equals(Inventory.Owner)))
        {
            _context.Log($"Containers here: {key} - window read empty ({baseline.Count} item(s) before), not said");
            return;
        }
        var ops = new JsonArray();
        var taken = new List<(int Cell, Take Take)>();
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
                var left = new Take(was.Slot, was.Json, NameOf(was.Json), Environment.TickCount64);
                Takes(key)[cell] = left;
                taken.Add((cell, left));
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
            var gone = new Take(was.Slot, was.Json, NameOf(was.Json), Environment.TickCount64);
            Takes(key)[cell] = gone;
            taken.Add((cell, gone));
        }
        if (ops.Count == 0)
            return;
        if (StashTabOf(key) is not int tab)
            Send(ChestKind.Window, key, ops.ToJsonString());
        else if (_session.Slot == 0)
            SayTab(tab, WindowJson(open));
        else
        {
            long seq = ++_seq;
            ops.Add(new JsonObject { ["seq"] = seq });
            _unanswered[key] = (seq, Environment.TickCount64);
            foreach (var (cell, take) in taken)
                _asked[(seq, cell)] = take;
            Send(ChestKind.Window, key, ops.ToJsonString(), 0);
        }
    }

    // A client's tab just loaded: its start is noted afresh till every item in it can be read and two looks running
    // read alike; then the host's word that came meanwhile is taken.
    private void Settle(string key, OpenContainer open)
    {
        var wait = _settling[key];
        var items = WindowItems(open);
        string read = string.Join("\n", items.Select(i => i.Json).OrderBy(j => j, StringComparer.Ordinal));
        var baseline = Base(key);
        baseline.Clear();
        foreach (var (cell, json, slot) in items)
            baseline[cell] = (json, slot);
        _rolled[key] = baseline.ToDictionary(p => p.Key, p => p.Value.Json);
        long age = Environment.TickCount64 - wait.Since;
        bool still = age >= SettleMs && read == wait.Read && items.Count == open.Items().Count(i => i.Slot.Exists);
        if (!still && age < SettleLimitMs)
        {
            _settling[key] = (wait.Since, read, wait.Word);
            return;
        }
        _settling.Remove(key);
        if (wait.Word != null)
            TakeStashFromHost(key, wait.Word, 0);
    }

    // A tab of the storage, whole, from the host to everyone.
    private void SayTab(int n, string word)
    {
        string key = StashKey(n);
        long stamp = NewStamp();
        _held[key] = Math.Max(Held(key), stamp);
        _owed[key] = (word, stamp);
        Send(ChestKind.Closed, key, word, Session.Everyone, stamp);
    }

    // A client's changes in its window of a tab not yet looked at, said now.
    private void FlushStash(Instance window)
    {
        if (_applying || _transientStash || _place == null || _session.Slot == 0 || window.IsNone
            || OurPlayer.State()?.Place != _place || StashTabOn(window) is not (int n and > 0))
            return;
        Reconcile(StashKey(n), new OpenContainer(window));
    }

    // Whether the host has yet to answer a change of ours to this tab: its word till then was made without it.
    private bool Unanswered(string key)
        => _unanswered.TryGetValue(key, out var sent) && Environment.TickCount64 - sent.At < AckMs;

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
                // send again. And what theirs made stands as the cell's word by nobody's hand of ours now - the
                // window's next taking against its rolled word reads this as the word theirs left, not a put to
                // keep: so their next telling of the cell makes one copy, not a second.)
                if (SlotAt(open, cell) is { } made && SlotJson(made.Slot) is { } read)
                {
                    baseline[cell] = (read, made.Slot);
                    Rolled(key)[cell] = read;
                }
                else
                {
                    baseline[cell] = (saved, default);
                    Rolled(key)[cell] = saved;
                }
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
            {
                // (Where the game's own taking of it would have run scr_steal: an item that came out of an owned
                // container's window carries the "HasOwner" the game marks such windows' items with - left as it is
                // in the pockets, the game reads its every later move as a theft from nothing. The game's own call
                // settles it the way a taking does - nothing for a clean item, the mark and a seen stealing for
                // owned goods, only while a loot window stands for one already stolen.)
                Game.CallScript("scr_steal", standing.Slot);
                _context.Log($"{standing.Name} and what {who} put in met in one cell of {key} - yours is back in your pockets");
            }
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
                // It is known by the rolled word alone: what stands reading as the word the cell opened with, or
                // the one their last word left, is the word - whoever's the cell's writer is said to be. A telling
                // that matched once sets the writer theirs, and their save-form telling after it reads otherwise:
                // ours standing under their writer is still nobody's word of ours, and held for a put it made a
                // second of everything. A put of ours reads otherwise than the rolled word - we changed the cell
                // by hand - save one put back where the rolled one stood: and that one, lost to theirs' word, loses
                // nothing - the same thing stands.)
                var mineNow = now.FirstOrDefault(n => n.Cell == cell);
                phantom = mineNow.Json != null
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
                // send again. And what theirs made stands as the cell's word by nobody's hand of ours now - ours
                // made way, or the cell stood empty - the same items told again read as this, a phantom, not a put
                // to keep: so one copy stays one, however often the word comes.)
                if (SlotAt(open, cell) is { } put && SlotJson(put.Slot) is { } readBack)
                {
                    baseline[cell] = (readBack, put.Slot);
                    Rolled(key)[cell] = readBack;
                }
                else
                {
                    baseline[cell] = (item, default);
                    Rolled(key)[cell] = item;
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

    // The host's word of a tab taken into our open window: the host's word is the tab, and the window is made to
    // stand as it says, cell for cell - what a cell of ours holds that the word doesn't have there (or has nothing
    // there at all) is gone, and what the word holds where we stand empty (or hold otherwise) is made where it says.
    // So a thing the host moved stands where the host moved it, and never beside where it lay: no second of
    // anything, however stale our list was that the window rolled from. What we put in a cell ourselves a moment
    // ago is ours still till the host's word knows of it (it's on its way as our put).
    private void TakeStashFromHost(string key, string json, int fromSlot)
    {
        if (JsonNode.Parse(json) is not JsonArray items)
            return;
        OpenContainer open = WindowOf(key);
        if (open.Window.IsNone)
            return;
        // (What we changed and haven't said is said first: then this word is older than it, and waits.)
        Reconcile(key, open);
        if (_settling.TryGetValue(key, out var wait))
        {
            _settling[key] = (wait.Since, wait.Read, json);
            return;
        }
        if (Unanswered(key))
            return;
        var baseline = Base(key);
        var writers = Writers(key);
        // (The host's word is the tab: our writer's marks go with the taking. What of ours it knows, it says;
        // what it doesn't was never heard of the host - a say of ours the host's window stood over, or one lost
        // on the way - and a mark left standing would keep our last say beside the host's word for ever: a
        // second of it. A put of ours still on its way is said again by our window's own save, and stands again
        // when the host's word next knows of it.)
        writers.Clear();
        // The word, cell by cell (an entry without a cell of its own is one to make somewhere free).
        var byCell = new Dictionary<int, JsonArray>();
        var free = new List<JsonArray>();
        foreach (JsonNode? entry in items)
            if (entry is JsonArray item && item.Count > 0)
            {
                if (ItemCell(item) is int cell)
                    byCell[cell] = item;
                else
                    free.Add(item);
            }
        // Our cells against the word's: kept where the word has the same thing there, gone where it doesn't.
        foreach (var (cell, js, slot) in WindowItems(open))
        {
            JsonArray? ofOurs = JsonNode.Parse(js) as JsonArray;
            if (ofOurs is { Count: > 0 }
                && byCell.TryGetValue(cell, out JsonArray? word) && SameItem(ofOurs, word))
            {
                baseline[cell] = (js, slot);    // (as the host has it already - and as it reads here, not as told)
                continue;
            }
            ItemDestroy(slot);
            baseline.Remove(cell);
            writers.Remove(cell);
            Rolled(key).Remove(cell);
            _context.Log($"Containers here: {key} cell {cell}: {NameOf(ofOurs)} gone - the host's word of the tab has the cell otherwise");
        }
        // The word's cells we stand empty in: made where the word says.
        foreach (var (cell, word) in byCell)
        {
            if (SlotAt(open, cell) is not null)
                continue;                   // (ours stands there yet - a put of ours, or made just now)
            MakeItem(open, key, word, cell, fromSlot, "the host's word");
        }
        // The word's cells without a place of their own: made where the window has room, if we lack the thing -
        // in the window, or in our pockets (one we took stands there while the word still says the tab: a second
        // of it in the window would be ours alone, never the host's - a phantom till the world is reloaded).
        foreach (JsonArray word in free)
        {
            if (WindowItems(open).Any(w => JsonNode.Parse(w.Json) is JsonArray mine && mine.Count > 0 && SameItem(mine, word)))
                continue;
            if (Inventory.Items().Any(i => SlotJson(i.Slot) is { } held && JsonNode.Parse(held) is JsonArray mine
                && mine.Count > 0 && SameItem(mine, word)))
                continue;
            MakeItem(open, key, word, FirstEmptyCell(open), fromSlot, "the host's word");
        }
        // Our list of the tab made the host's word's, now, not at our window's next save: our snapshot of the tab
        // is never staler than the host's last word - whatever is answered or asked out of it says what the host
        // last said, and our window's own save will say the same again.
        if (StashTabOf(key) is int n && StashList(n) is { } list && DsList.FromJson(json) is { } given)
        {
            try
            {
                list.AssignFrom(given);
                _tabLast[n - 1] = TabJson(list) ?? json;
            }
            finally { given.Destroy(); }
        }
    }

    // A client's changes of a tab, merged by the host: into its window of the tab where one is open, else into its
    // list. The sender is answered first and the tab said whole after, so what it takes next already knows of them.
    private void ApplyStashOps(string key, int n, string json, RemotePlayer from)
    {
        if (_place == null || JsonNode.Parse(json) is not JsonArray ops)
            return;
        OpenContainer open = WindowOf(key);
        DsList? list = StashList(n);
        var entries = new List<JsonArray>();
        var slots = new Dictionary<JsonArray, Instance>(ReferenceEqualityComparer.Instance);
        if (!open.Window.IsNone)
        {
            Reconcile(key, open);                       // (our own changes first: they were here before theirs)
            foreach (var (_, item, slot) in WindowItems(open))
                if (JsonNode.Parse(item) is JsonArray mine)
                {
                    entries.Add(mine);
                    slots[mine] = slot;
                }
        }
        else if (list is { } tab)
        {
            for (int i = 0; i < tab.Count; i++)
                if (DsList.From(tab[i]) is { Exists: true } entry && entry.ToJsonNode() is JsonArray mine && mine.Count > 0)
                    entries.Add(mine);
        }
        else
            return;
        StashMerge.Result result = StashMerge.Apply(entries, ops);
        var answer = new JsonArray();
        foreach (var (cell, item) in result.Denied)
            answer.Add(new JsonObject { ["c"] = cell, ["x"] = item.DeepClone() });
        if (!open.Window.IsNone)
        {
            var kept = new HashSet<JsonArray>(result.Entries, ReferenceEqualityComparer.Instance);
            var baseline = Base(key);
            foreach (var (item, slot) in slots)
                if (!kept.Contains(item))
                {
                    if (CellKey(slot) is int cell)
                        baseline.Remove(cell);
                    ItemDestroy(slot);
                }
            foreach (JsonArray item in result.Entries)
            {
                if (slots.ContainsKey(item))
                    continue;
                // (Moved from the cell they named: the game's own loader finds it room.)
                int asked = result.Moved.TryGetValue(item, out int theirs) ? theirs : ItemCell(item) ?? -1;
                var before = open.Items().Select(i => i.Slot).ToHashSet();
                if (!LoadItem(open, item.ToJsonString(), result.Moved.ContainsKey(item) ? -1 : asked))
                {
                    answer.Add(new JsonObject { ["c"] = asked, ["r"] = item.DeepClone() });
                    continue;
                }
                foreach (var (cell, read, slot) in WindowItems(open))
                    if (!before.Contains(slot))
                        baseline[cell] = (read, slot);
            }
        }
        else if (list is { } tab && !result.Entries.SequenceEqual(entries, ReferenceEqualityComparer.Instance))
        {
            var merged = new JsonArray();
            foreach (var entry in result.Entries)
                merged.Add(entry.DeepClone());
            if (DsList.FromJson(merged.ToJsonString()) is not { } given)
                return;
            try
            {
                tab.AssignFrom(given);
            }
            finally { given.Destroy(); }
            _context.Log($"{key} list rewritten, meant: {Describe(merged.ToJsonString())}; reads: {Describe(TabJson(tab) ?? "null")}");
        }
        foreach (var (item, cell) in result.NoRoom)
            answer.Add(new JsonObject { ["c"] = cell, ["r"] = item.DeepClone() });
        if (ops.OfType<JsonObject>().Select(o => o["seq"]).FirstOrDefault(s => s != null) is { } seq)
            answer.Add(new JsonObject { ["seq"] = seq.DeepClone() });
        Send(ChestKind.Window, key, answer.ToJsonString(), from.Slot);
        if ((open.Window.IsNone ? TabJson(list) : WindowJson(open)) is { } word)
        {
            if (open.Window.IsNone)
                _tabLast[n - 1] = word;
            SayTab(n, word);
        }
        _context.Log($"Containers here: {key} - {from.Name}'s changes merged ({result.Denied.Count} taking(s) refused)");
    }

    // The host's answer to changes of ours: a taking of a thing already gone is taken back off our player; a put it
    // had no room for comes back to us; and the tab's next word may be taken.
    private void StashAnswered(string key, string json)
    {
        if (JsonNode.Parse(json) is not JsonArray answer
            || answer.OfType<JsonObject>().Select(o => o["seq"]).FirstOrDefault(s => s != null) is not { } node)
            return;
        long seq = node.GetValue<long>();
        OpenContainer open = WindowOf(key);
        foreach (JsonObject op in answer.OfType<JsonObject>())
        {
            int cell = op["c"]?.GetValue<int>() ?? -1;
            if (op["x"] is JsonArray && _asked.TryGetValue((seq, cell), out Take take))
            {
                // (Only the very slot we took, still in our pockets - never another found by its name.)
                if (take.Slot.Exists && Instance.Of(take.Slot.Get("owner")).Equals(Inventory.Owner))
                {
                    ItemDestroy(take.Slot);
                    _context.Log($"{take.Name} was already gone from {key} - yours is taken off you");
                }
                else
                    _context.Log($"{take.Name} was already gone from {key} - ours has moved on, left alone");
            }
            else if (op["r"] is JsonArray refused && !open.Window.IsNone && SlotAt(open, cell) is { } standing
                && JsonNode.Parse(SlotJson(standing.Slot) ?? "null") is JsonArray mine && SameItem(mine, refused))
            {
                Base(key).Remove(cell);
                if (!Game.CallScript("scr_inventory_add", default, Inventory.Owner, standing.Slot).AsBool)
                {
                    standing.Slot.Set("forced_drop", true);
                    Game.CallBuiltinAs("event_user", standing.Slot, standing.Slot, 15);
                }
                else
                    Game.CallScript("scr_steal", standing.Slot);   // (as a taking of it would have run - see Relocate)
                _context.Log($"{standing.Name} had no room in {key} - back with you");
            }
        }
        foreach (var asked in _asked.Keys.Where(k => k.Seq == seq).ToArray())
            _asked.Remove(asked);
        if (_unanswered.TryGetValue(key, out var last) && last.Seq <= seq)
            _unanswered.Remove(key);
    }

    // Makes a word's item in an open window, where the word says (or where there's room): the game's own loading of
    // a saved item does the making and the placing. As it reads back here the cell's word is set - the window's next
    // look won't send what it made as a change of ours - and the maker's slot stands the cell's writer. False if
    // nothing of it lived (the game's own alarm can take a made item apart).
    private bool MakeItem(OpenContainer open, string key, JsonArray word, int cell, int fromSlot, string whose)
    {
        string told = word.ToJsonString();
        if (!LoadItem(open, told, cell))
        {
            _context.Log($"Containers here: couldn't make {NameOf(word)} for {key} as {whose} has it");
            return false;
        }
        if (SlotAt(open, cell) is { } put && SlotJson(put.Slot) is { } read)
        {
            Base(key)[cell] = (read, put.Slot);
            Rolled(key)[cell] = read;
        }
        else
        {
            Base(key)[cell] = (told, default);
            Rolled(key)[cell] = told;
        }
        Writers(key)[cell] = fromSlot;
        return true;
    }

    // Two tellings of one thing: its name, its charge, its stack - never how it's told (the game's save of a tab
    // keeps an item's look out of its data where our telling of a window's slot carries it, so the same item never
    // reads alike across the two forms).
    private static bool SameItem(JsonArray a, JsonArray b)
        => NameOf(a) == NameOf(b) && ChargeOf(a) == ChargeOf(b) && StackOf(a) == StackOf(b);

    // The first cell of a window that stands empty (none: -1) - where a word's placeless thing goes.
    private static int FirstEmptyCell(OpenContainer open)
    {
        for (int cell = 0; cell < 1024; cell++)
        {
            if (CellAt(open, cell).IsNone)
                break;
            if (SlotAt(open, cell) is null)
                return cell;
        }
        return -1;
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
        // (A tab of the caravan's storage has its list even with no window of it open here and none closed a moment
        // ago: the list is what we hold of it, and its word goes for an ask at any time - a client's autosort asks.)
        else if (StashTabOf(key) is int tab && TabJson(StashList(tab)) is { } held)
            json = held;
        else
            return;
        Send(ChestKind.WindowState, key, json, to.Slot);
        _context.Log($"Containers here: {key} answered to {to.Name} ({Describe(json)})");
    }

    // A client's autosort asked the tab sorted: the shared tab is this game's word, and the sorting is done here -
    // on the window of the tab open here, or one made for the moment if none is (the game's own sort, over the
    // window's items) - and the sorted tab is said back the same breath, so its word goes to everyone at once, and
    // to the asker again for its window to be taken over by it, cell for cell. The client's word of what it holds
    // is never taken for the tab: it has no say over what the tab holds, only over that it asks it sorted.
    private void SortAsked(RemotePlayer to, string key)
    {
        if (StashTabOf(key) is not int n)
            return;
        if (!_applying)
        {
            try
            {
                SortStashTab(n, key);
                _context.Log($"Containers here: {key} sorted as {to.Name}'s autosort asked");
            }
            catch (Exception e)
            {
                _context.Log($"Containers here: {key} - the sort {to.Name} asked stopped - {e.Message}");
            }
        }
        AnswerWindow(to, key);
    }

    // The tab sorted as the game sorts a window of it: on the window of the tab open here, else on one made for the
    // moment, saved into its tab and destroyed as it came - the game's own save of the window says the sorted tab to
    // the others the same breath. A window of ours that stands is saved by none of this: the game's own save of a
    // window (its user event 3) takes the items it saved apart with it - it is the save of a window on its way out -
    // so it is said of a window of the moment only. A standing window keeps the sorted items it was re-laid with:
    // while it stands it is the tab, its word going to the others as is (StashWatch) and into its list at the upkeep
    // save and the close, as the game's own does. So the tab is ever the sorted one, in every game - the asker's
    // window and any other window of the tab stand as it says, cell for cell, and no window of a stale order is left
    // anywhere, however long a window of ours stays open.
    private void SortStashTab(int n, string key)
    {
        Instance window = StashOpenOn(n);
        bool made = false;
        if (window.IsNone)
        {
            // (Its making loads the tab, and the loading is said of no holding - see StashOpened.)
            _transientStash = true;
            try
            {
                window = StashWindowAlone(n);
            }
            finally { _transientStash = false; }
            if (window.IsNone)
                return;
            made = true;
        }
        try
        {
            Game.CallScript("scr_inventory_sort", default, window);
            if (made)
            {
                // (The game's own save of a window of the tab: the sorted items are said back into the tab's list,
                // and the save's saying goes out to the others the same breath - StashSaved, on the hook of the
                // save. The save takes the window's items apart as it saves; a window of the moment minds not - it
                // goes as it came, just after.)
                Game.CallBuiltinAs("event_user", window, window, 3);
                _context.Log($"Containers here: {key} sorted on a window of its own, made for the moment");
            }
            else
                _context.Log($"Containers here: {key} sorted");
        }
        finally
        {
            if (made)
            {
                // (A window made for the moment goes as it came: it was never opened - never on the game's Esc
                // list. Its going is not a saving: the game's own shut of a window clears the lists it read - the
                // tab's among them - so no word is said of the going (StashSaved holds its tongue), and the sorted
                // word said a breath before is put back into the tab it emptied.)
                string? sorted = TabJson(StashList(n));
                _transientStash = true;
                try
                {
                    Game.CallBuiltin("instance_destroy", window);
                }
                finally { _transientStash = false; }
                if (sorted is { } word && StashList(n) is { } list && TabJson(list) != word
                    && DsList.FromJson(word) is { } given)
                {
                    try
                    {
                        list.AssignFrom(given);
                        _tabLast[n - 1] = TabJson(list) ?? word;
                        _context.Log($"Containers here: {key} - the window made for the sort took the tab's items with it: put back");
                    }
                    finally { given.Destroy(); }
                }
            }
        }
    }

    // A window of the tab, made for the moment: the tab loaded into it as the game loads a tab of one, so the game's
    // own sort has the tab's items as instances to sort, and the game's own save of a window takes them back into
    // the tab. None made (the tab isn't there to read): default.
    private Instance StashWindowAlone(int n)
    {
        if (StashList(n) is not { } tab)
            return default;
        Instance window = Game.CallBuiltin("instance_create_depth", 0, 0, -12101,
            (int)GameObjectId.o_stash_inventory).AsInstance;
        if (window.IsNone)
            return default;
        try
        {
            // (The window made itself with its first tab's items in it: its reading of the first is cleared for the
            // asked tab's without a word said of the first - the first tab's list is as it was, the window's items
            // were its reading, and nothing of the window's was changed.)
            window.Set("stashList", tab.Id);
            Game.CallBuiltinAs("event_user", window, window, 4);
            return window;
        }
        catch (Exception)
        {
            Game.CallBuiltin("instance_destroy", window);
            throw;
        }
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
        // (A window of the tab made for a moment - a sort asked of the host - loads and saves it without anyone
        // holding the storage: nothing of holding is said for it, and nothing asked of those at it.)
        if (_transientStash)
            return;
        string key = StashKey(n);
        _context.Log($"{key} loaded: list has {Describe(TabJson(StashList(n)) ?? "null")}, window has {WindowItems(new OpenContainer(window)).Count}");
        SendPlain(ChestKind.Opened, key);
        // (Another tab come up: the tabs left behind are given up - the holding is of the storage, one window of
        // it, whatever tab it's turned to. Said of a first opening too, of tabs never held: it gives up nothing.)
        for (int other = 1; other <= StashTabs.Length; other++)
            if (other != n && _stashHeld.Remove(other))
                SendPlain(ChestKind.Closed, StashKey(other));
        _stashHeld.Add(n);
        _tabLast[n - 1] = TabJson(StashList(n)) ?? _tabLast[n - 1];
        // (The storage opened on the host: every tab's word said anew, changed lately or no - a snapshot that
        // missed a saying of ours, away or joining or one lost on the way, is made the host's straight away,
        // not at the host's next change. The host's list is the tab; here is its word, and none of it waits.)
        if (_session.Slot == 0)
            for (int tab = 1; tab <= StashTabs.Length; tab++)
                if (TabJson(StashList(tab)) is { } word)
                {
                    string tabKey = StashKey(tab);
                    long stamp = NewStamp();
                    _held[tabKey] = Math.Max(Held(tabKey), stamp);
                    _owed[tabKey] = (word, stamp);
                    Send(ChestKind.Closed, tabKey, word, Session.Everyone, stamp);
                }
        var baseline = Base(key);
        baseline.Clear();
        _writer.Remove(key);
        foreach (var (cell, item, slot) in WindowItems(new OpenContainer(window)))
            baseline[cell] = (item, slot);
        // (What the window opened with, as a container's is: another game's word of a cell that reads otherwise
        // than our opening word - the game's save keeps an item's look out of its data, ours carries it - is our
        // phantom to lose, not a put of ours to keep. Without this their word made a second of everything.)
        _rolled[key] = baseline.ToDictionary(p => p.Key, p => p.Value.Json);
        // The window stands as our list had it - and our list is ours only till the host's word says otherwise:
        // what we open on is asked of the host (its word is the tab, whatever our list had kept), and the host's
        // word back is taken over the window, cell for cell. (The host, opening, asks those with it open instead:
        // what they put in while it had no window of its own is said there, and only added to the host's word.)
        if (_session.Slot != 0)
        {
            _settling[key] = (Environment.TickCount64, "", null);
            _awaiting.Add(key);
            SendPlain(ChestKind.WindowRequest, key, 0);
        }
        // (The host asks those with a container open what's in theirs - the caravan's storage never: its word is
        // the host's list, which heard what they did with their windows open, cell by cell, as they said it, and
        // its window stands on that word. To ask is to hear a window's stale word of the tab again - their word of
        // it as it stood before the sorts and moves of ours displaced what they saw - and make seconds of it.)
        else if (StashTabOf(key) is not (int and > 0) && _inUse.TryGetValue(key, out var users) && users.Count > 0)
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
        // (_transientStash: the window made for a sort, in its going - its destruction is not a saving, and the
        // emptied word a dying window's save would say is not the tab; the sorted word was said a breath before.)
        if (_applying || _transientStash || _place == null || window.IsNone || OurPlayer.State()?.Place != _place
            || StashTabOn(window) is not (int n and > 0) || TabJson(StashList(n)) is not { } json
            || json == _tabLast[n - 1])
            return;
        long stamp = NewStamp();
        string key = StashKey(n);
        _held[key] = Math.Max(Held(key), stamp);
        _closedAt[key] = Environment.TickCount64;
        _tabLast[n - 1] = json;
        // (A client's word of the tab whole is no say over the host's list: what it did with its window open it
        // has said cell by cell already, and the host says the tab to everyone - a client's whole word would only
        // go out and come back dropped.)
        if (_session.Slot == 0)
        {
            _owed[key] = (json, stamp);
            Send(ChestKind.Closed, key, json, Session.Everyone, stamp);
        }
    }

    // The caravan's storage changed outside any window we hold - a tab's list against what we last knew it held
    // (the game's per-turn save of an open window, fodder taken for the horses, gold counted out): the change goes
    // to the others, stamped. The window itself is never taken back: its own save is its own word.
    private void StashWatch()
    {
        // (The host's word of every tab, said anew every 15 s whether it changed or no: a snapshot that
        // missed a saying - away, joining, one lost on the way - is made straight again whatever became of the
        // saying it missed. Said seldom: each saying of a big tab is its whole word serialized and compressed,
        // and a saying missed waits for this long to be made straight - a packet lost is made good in a breath
        // of play, not worth saying the whole stash for twice a second. A client's word is its own game's
        // alone; only the host's word is the tab.)
        bool sayAll = _session.Slot == 0 && Environment.TickCount64 - _stashSaidAllAt >= 15000;
        if (sayAll)
            _stashSaidAllAt = Environment.TickCount64;
        for (int n = 1; n <= StashTabs.Length; n++)
        {
            if (TabJson(StashList(n)) is not { } json || (json == _tabLast[n - 1] && !sayAll))
                continue;
            // (The host's window open on a tab is ahead of its list: that is what's said of it.)
            if (_session.Slot == 0 && StashOpenOn(n) is { IsNone: false } window)
            {
                if (sayAll)
                    SayTab(n, WindowJson(new OpenContainer(window)));
                continue;
            }
            bool changed = json != _tabLast[n - 1];
            _tabLast[n - 1] = json;
            string key = StashKey(n);
            // (A client's word of the tab whole is no say over the host's list - ReceiveStash takes a tab whole
            // from the host alone - so a client keeps its own counsel here: its word would only go out and come
            // back dropped, a packet and a log line for nothing, wherever it went. What a client does to a tab
            // with its window open is said cell by cell, as it says it.)
            if (_session.Slot != 0)
                continue;
            long stamp = NewStamp();
            _held[key] = Math.Max(Held(key), stamp);
            // (A tab's open window is saved back into its list every turn - the stash window's own upkeep - and
            // that word is the window's: taking it into the window would meet it reading otherwise than our slots
            // do (the game's save keeps an item's look out of its data; our telling of a slot carries it) and put
            // a second copy of everything in. While the window is open it is the truth: what it holds goes to the
            // others as is, and the list follows it at the close, as the game's own does.)
            _owed[key] = (json, stamp);
            Send(ChestKind.Closed, key, json, Session.Everyone, stamp);
            if (changed)
                _context.Log($"{key} changed outside its window: sent");
        }
    }

    // News of a tab of the caravan's storage, by who said it: the host's word is the tab - a client's window open on
    // it stands as the word has it, cell for cell (TakeStashFromHost), and a client's window shut takes the word for
    // its list whole. The host hears a client's word only cell by cell, and only as far as each cell's word agrees
    // with what the host holds (ApplyStashOps with its window shut; with one open, the window is the tab and the
    // word is no say over it): nothing the host holds goes for a client's saying.
    private void ReceiveStash(string key, int n, long stamp, string json, RemotePlayer from)
    {
        _held[key] = Math.Max(Held(key), stamp);
        if (WindowOf(key) is { Window.IsNone: false })
        {
            if (from.Slot == 0)
                TakeStashFromHost(key, json, from.Slot);
            else
                // (A client's word of the tab whole, at a window of it open here: no say over the window's own -
                // the window is the tab as it stands, and their word of it is stale by whatever ours has done to
                // it since theirs was made - a sort, a move. A second of what the window holds is never made of
                // it. What they did with their window open came before it, cell by cell, heard as they said it.)
                _context.Log($"Containers here: {key} - {from.Name}'s word of the tab is no say over the window's own, dropped");
            return;
        }
        if (from.Slot != 0)
        {
            // (A client's word of the tab whole is no say over the host's list: what they did with their window
            // open came before it, cell by cell, heard against the list's own word of each cell - ApplyStashOps.
            // What their closing says beyond that is theirs alone, and is never taken for the tab.)
            _context.Log($"Containers here: {key} - {from.Name}'s closing word of the tab is no say over the host's list");
            return;
        }
        // (The word we already hold as the tab stands - the host's word said anew whether it changed or no - is
        // nothing to take: parsing and making it again would rebuild every item of the tab in the game for
        // nothing, each little while, a big stash said every second breath.)
        if (json == _tabLast[n - 1])
            return;
        if (Unanswered(key) || StashList(n) is not { } list || DsList.FromJson(json) is not { } given)
            return;
        try
        {
            list.AssignFrom(given);
        }
        finally { given.Destroy(); }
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

    // The autosort button pressed (its user event 0 does the sorting): on a client in a shared world, one of the
    // caravan storage's asks the host to sort the tab and takes its word back - the client's own game never sorts
    // the shared tab. Any other press (the player's own inventory, a host's, no one else in the world) sorts as the
    // game does. (Should the asking ever read awry, the game's own sort goes: a pocket's sort is no one else's.)
    // As with every "before" hook here, true skips the game's own code and false lets it run.
    private bool SortPressed(Instance button)
    {
        try
        {
            if (_applying || _place == null || _session.Slot == 0 || !_inSharedWorld()
                || StashTabOn(StashWindowOf(button)) is not (int n and > 0))
                return false;
            FlushStash(StashWindowOf(button));
            string key = StashKey(n);
            _awaiting.Add(key);
            SendPlain(ChestKind.SortRequest, key, 0);
            _context.Log($"{key}: autosort on a client asks the host to sort the tab");
            return true;
        }
        catch (Exception e)
        {
            _context.Log($"autosort: the ask to the host stopped ({e.Message}) - the game's own sort goes");
            return false;
        }
    }

    // The autosort button's press has run (the host's, or any press the game sorted itself): a press on the caravan
    // storage's sorts the tab's window here once more, so the host's word of the tab is ever the sorted one however
    // the game's own run of the press came to nothing - a guard of its own, the tab switched under the button.
    // (Sorting what's sorted is nothing; a pocket's sort isn't a tab's.)
    private bool SortRan(Instance button)
    {
        try
        {
            if (_applying || _place == null || _session.Slot != 0 || !_inSharedWorld()
                || StashTabOn(StashWindowOf(button)) is not (int n and > 0))
                return true;
            Instance window = StashOpenOn(n);
            if (window.IsNone)
                return true;
            Game.CallScript("scr_inventory_sort", default, window);
            _context.Log($"{StashKey(n)}: autosort run on the window here");
        }
        catch (Exception e)
        {
            _context.Log($"autosort: the sort on the window stopped - {e.Message}");
        }
        return true;
    }

    // The window an autosort button sorts: the game binds each button to the window it serves by its object -
    // owner_object (the inventory's sort button: o_inventory; the caravan storage's: o_stash_inventory). Only the
    // storage's button is ours to take, and the window of it open here - the inventory's sort is the player's own
    // pockets, nothing of anyone's shared. Anything else, or none of the storage's windows open: default.
    private static Instance StashWindowOf(Instance button)
    {
        if (button.IsNone)
            return default;
        GmValue ownerObject = button.Get("owner_object");
        if (ownerObject.Kind is not GmKind.Real
            || Gm.ObjectGetName(ownerObject.AsInt) is not ("o_stash_inventory" or "o_stash_inventory_right"))
            return default;
        return StashOpen()?.Window.Window ?? default;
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
        // (A tab of the caravan's storage is said whole again and again - the host's word said anew whether it
        // changed or no - and its own ways log what's taken of it; the word's mere arrival is nothing to say.)
        if (packet.Data.Length > 0 && packet.Kind is ChestKind.Closed or ChestKind.Contents or ChestKind.WindowState
            && StashTabOf(packet.Key) is not > 0)
            _context.Log($"Containers here: {packet.Key} {packet.Kind} from {from.Name}, stamp {packet.Stamp} (held {Held(packet.Key)})");
        // (Opened, closed or said by another: it's unlocked in their game - so in ours. The owner's Contents: it
        // has opened it, so the same. A roll ask says nothing of opening: no one has.)
        if (packet.Kind != ChestKind.RollRequest)
            _unlock.Add(packet.Key);
        switch (packet.Kind)
        {
            case ChestKind.Opened:
                Use(packet.Key).Add(from.Slot);
                return;
            case ChestKind.WindowRequest:
                AnswerWindow(from, packet.Key);
                return;
            case ChestKind.SortRequest:
                SortAsked(from, packet.Key);
                return;
            case ChestKind.RollRequest when _ownership.Role == AreaRole.Owner && _ownership.Place == _place:
                RollAsked(from, packet.Key);
                return;
            case ChestKind.RollRequest:
                _context.Log($"Containers here: {packet.Key} - {from.Name}'s roll ask ignored: we don't run this place");
                return;
            case ChestKind.WindowState:
                if (!_awaiting.Remove(packet.Key))
                {
                    _context.Log($"Containers here: {packet.Key} - {from.Name}'s window state came unwanted, dropped");
                    return;
                }
                string state = JoinCompression.Decompress(packet.Data);
                if (StashTabOf(packet.Key) is int stashTab)
                    ReceiveStash(packet.Key, stashTab, packet.Stamp, state, from);
                else
                    TakeSnapshot(packet.Key, state, from.Name, from.Slot);
                return;
            case ChestKind.Window:
                // A tab of the caravan's storage: a client's changes are the host's to merge; the host's only
                // word cell by cell is its answer to ours.
                if (StashTabOf(packet.Key) is int opsTab)
                {
                    if (_session.Slot == 0)
                        ApplyStashOps(packet.Key, opsTab, JoinCompression.Decompress(packet.Data), from);
                    else if (from.Slot == 0)
                        StashAnswered(packet.Key, JoinCompression.Decompress(packet.Data));
                    return;
                }
                ApplyWindowOps(packet.Key, JoinCompression.Decompress(packet.Data), from);
                return;
        }
        // Closed (theirs no longer), or the owner's as it is: ours made the same - now, if it's on screen and shut
        // here; else when it is. One open here takes a closer's state into its window instead (their closing is
        // newer than what our window was rolled from); the owner's say is of its loot_list, older than a live window.
        // Only news newer than what we hold of the container changes it - the last to close it decides, the same way
        // in every game; the owner's word with no stamp stands only where nothing is held at all.
        if (packet.Kind == ChestKind.Closed && Use(packet.Key) is { } users)
        {
            // (A tab of the caravan's storage is said with contents on every save of it - close, tab switch, the
            // game's own keeping of an open one - and the word says what the tab holds, nothing of who holds it:
            // only a tab's word without contents is its holding given up. The containers' closing word always
            // carries what was in them, and is the closing.)
            if ((packet.Data.Length == 0) == (StashTabOf(packet.Key) is > 0)
                && users.Remove(from.Slot) && users.Count == 0)
                _inUse.Remove(packet.Key);
        }
        // A tab of the caravan's storage: the host's word of it is the tab, and stands whatever the stamps say (a
        // stamp is told by each game's own clock, and a client's stands newer by its clock alone). A client's word
        // of it is no say over the tab: another client's isn't heard at all, and the host hears a client's only
        // cell by cell, as far as each cell's word agrees with what the host holds (see ReceiveStash).
        if (StashTabOf(packet.Key) is int tab)
        {
            if (packet.Data.Length == 0)
                return;
            if (from.Slot != 0 && _session.Slot != 0)
            {
                _context.Log($"Containers here: {packet.Key} - {from.Name}'s word of the tab is no say over the host's, dropped");
                return;
            }
            ReceiveStash(packet.Key, tab, packet.Stamp, JoinCompression.Decompress(packet.Data), from);
            return;
        }
        if (packet.Data.Length == 0 || !Newer(packet.Key, packet.Stamp))
        {
            if (packet.Data.Length > 0)
                _context.Log($"Containers here: {packet.Key} {packet.Kind} from {from.Name} is no newer than what we hold, skipped");
            return;
        }
        string json = JoinCompression.Decompress(packet.Data);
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
            if (_rollAsked.Remove(packet.Key))
                _rollOpen.Add(packet.Key);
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

    // What each cell of an open window of ours last stood as by nobody's hand of ours (see _rolled) - made if absent,
    // so a word theirs made into a cell is always marked the cell's word after it.
    private Dictionary<int, string> Rolled(string key)
    {
        if (!_rolled.TryGetValue(key, out var rolled))
            _rolled[key] = rolled = new Dictionary<int, string>();
        return rolled;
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
                if (item.Count > 5)
                    standing.Slot.Set("charge", item[5]);   // (the data came as it was sent, and stays as it came: writing
                                                            // the charge in it too would make a made item read otherwise
                                                            // than it was sent wherever its kind keeps no charge in its
                                                            // data - a bottle - and the two words would never settle)
                GmValue shift = Game.CallBuiltin("ds_map_find_value", data, "index_shift");
                standing.Slot.Set("i_index_shift", shift.IsUndefined ? 0 : shift);
                // (the loader's fallback put it elsewhere: to its cell. A cell under 0 names none - where the
                // telling said none, the loader's own free cell stands.)
                if (cell >= 0 && CellKey(standing.Slot) != cell)
                    MoveToCell(standing.Slot, CellAt(open, cell));
                // (And where no cell holds it - the window had no room for the loader's fallback either - the made
                // item would stand in the window unseen, the cell remembered here as holding it, the window's next
                // look saying the cell emptied and the others destroying theirs while ours lingered on. Not made:
                // the leftover goes, the word may land again when there's room.)
                if (CellKey(standing.Slot) is null)
                {
                    ItemDestroy(standing.Slot);
                    return false;
                }
                made = true;
            }
            return made;                                // (false: nothing of it lived - the game's own alarm can take a made
                                                        // item apart. Then the cell is left as it was, not remembered as
                                                        // what was sent: that would have the other game's copy taken for
                                                        // gone the next look said the cell empty.)
        }
        finally { batch.Destroy(); }
    }

    // An item slot taken away as the game does (its own leaving first - taken off, if it was on).
    // For multi-cell items, also clear all covered cells' itemID to prevent ghost items.
    private static void ItemDestroy(Instance slot)
    {
        if (!slot.IsNone && slot.Exists)
        {
            // Clear all cells covered by this item (for multi-cell items) before destroying
            Game.CallScript("scr_item_cells_update", default, slot, false);
            Game.CallScript("scr_item_destroy", default, slot, true);
        }
    }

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

    // A saved item's charge (its entry's fifth value: the uses left in it) and stack (its sixth).
    private static double ChargeOf(JsonArray item)
        => item.Count > 5 && item[5]?.GetValueKind() == JsonValueKind.Number ? item[5]!.GetValue<double>() : 0;

    private static double StackOf(JsonArray item)
        => item.Count > 6 && item[6]?.GetValueKind() == JsonValueKind.Number ? item[6]!.GetValue<int>() : 1;

    private static string NameOf(string json)
        => JsonNode.Parse(json) is JsonArray item ? NameOf(item) : "";
}

// A client's changes of a tab of the caravan's storage merged into what the host holds - items as the game saves
// them, nothing of the game's called. Each change is a difference, never a second telling of what's there: what left
// a cell is taken (where it says, else wherever it lies), what filled one is added (there if free, else elsewhere in
// that container), and a stack grown or lessened moves the host's stack by as much.
internal static class StashMerge
{
    internal sealed class Result
    {
        public List<JsonArray> Entries = new();
        public List<(int Cell, JsonArray Item)> Denied = new();                  // taken, but already gone
        public List<(JsonArray Item, int Cell)> NoRoom = new();                 // put, with nowhere to go
        public Dictionary<JsonArray, int> Moved = new(ReferenceEqualityComparer.Instance); // added elsewhere: from
    }

    public static Result Apply(IEnumerable<JsonArray> held, JsonArray ops)
    {
        var result = new Result { Entries = held.ToList() };
        var entries = result.Entries;
        var left = new Dictionary<int, JsonArray>();
        var filled = new Dictionary<int, JsonArray>();
        foreach (JsonObject op in ops.OfType<JsonObject>())
        {
            int cell = op["c"]?.GetValue<int>() ?? -1;
            if (cell < 0)
                continue;
            if (op["w"] is JsonArray { Count: > 0 } was)
                left[cell] = was;
            if (op["j"] is JsonArray { Count: > 0 } put)
                filled[cell] = put;
        }
        // A "put" of exactly what already stands in that cell is no put: their window and ours agree there, however
        // theirs came to say it. What stands there is not to be taken for some other taking either. (A stack grown or
        // lessened is still a difference, below.)
        var agreed = new HashSet<JsonArray>(ReferenceEqualityComparer.Instance);
        foreach (var (cell, put) in filled.ToList())
        {
            if (left.TryGetValue(cell, out JsonArray? was) && SameKind(was, put) && Stack(was) != Stack(put))
                continue;
            if (entries.FirstOrDefault(e => Cell(e) == cell && Same(e, put)) is not { } there)
                continue;
            agreed.Add(there);
            left.Remove(cell);
            filled.Remove(cell);
        }
        // The same thing in the same cell, before and after: its stack moved, or only how it's told.
        foreach (var (cell, put) in filled.ToList())
        {
            if (!left.TryGetValue(cell, out JsonArray? was) || !SameKind(was, put))
                continue;
            left.Remove(cell);
            filled.Remove(cell);
            double delta = Stack(put) - Stack(was);
            int at = entries.FindIndex(e => Cell(e) == cell && SameKind(e, was));
            if (at < 0)
                at = entries.FindIndex(e => SameKind(e, was));
            if (delta > 0)
            {
                if (at >= 0 && Cell(entries[at]) == cell)
                    entries[at] = Restacked(put, Stack(entries[at]) + delta);
                else
                    Add(result, Restacked(put, delta), cell);
            }
            else if (at >= 0)
            {
                double now = Stack(entries[at]) + delta;
                if (delta == 0)
                {
                    if (Stack(entries[at]) == Stack(put))
                        entries[at] = Placed(put, Cell(entries[at]) ?? cell);
                }
                else if (now > 0)
                    entries[at] = Restacked(Placed(put, Cell(entries[at]) ?? cell), now);
                else
                    entries.RemoveAt(at);
            }
        }
        // Every taking before any put, so a thing moved from one cell to another is one thing.
        foreach (var (cell, was) in left)
        {
            int at = entries.FindIndex(e => !agreed.Contains(e) && Cell(e) == cell && Same(e, was));
            if (at < 0)
                at = entries.FindIndex(e => !agreed.Contains(e) && Same(e, was));
            if (at < 0)
                result.Denied.Add((cell, was));
            else
                entries.RemoveAt(at);
        }
        foreach (var (cell, put) in filled)
            Add(result, (JsonArray)put.DeepClone(), cell);
        return result;
    }

    private static void Add(Result result, JsonArray item, int cell)
    {
        var used = result.Entries.Select(e => Cell(e) ?? -1).ToHashSet();
        int free = cell;
        for (int index = 0; index < 1024 && used.Contains(free); index++)
            free = cell / 1024 * 1024 + index;
        if (used.Contains(free))
        {
            result.NoRoom.Add((item, cell));
            return;
        }
        if (free != cell)
        {
            item = Placed(item, free);
            result.Moved[item] = cell;
        }
        result.Entries.Add(item);
    }

    private static bool SameKind(JsonArray a, JsonArray b) => Name(a) == Name(b) && Number(a, 5, 0) == Number(b, 5, 0);

    private static bool Same(JsonArray a, JsonArray b) => SameKind(a, b) && Stack(a) == Stack(b);

    private static string Name(JsonArray item)
        => item.Count > 0 && item[0]?.GetValueKind() == JsonValueKind.String ? item[0]!.GetValue<string>() : "";

    private static double Stack(JsonArray item) => Number(item, 6, 1);

    private static double Number(JsonArray item, int at, double otherwise)
        => item.Count > at && item[at]?.GetValueKind() == JsonValueKind.Number
            ? double.Parse(item[at]!.ToJsonString(), System.Globalization.CultureInfo.InvariantCulture) : otherwise;

    private static int? Cell(JsonArray item)
    {
        double container = Number(item, 2, -1), index = Number(item, 3, -1);
        return container >= 0 && index >= 0 ? (int)container * 1024 + (int)index : null;
    }

    private static JsonArray Placed(JsonArray item, int cell)
    {
        var copy = (JsonArray)item.DeepClone();
        if (copy.Count > 3)
        {
            copy[2] = cell / 1024;
            copy[3] = cell % 1024;
        }
        return copy;
    }

    private static JsonArray Restacked(JsonArray item, double stack)
    {
        var copy = (JsonArray)item.DeepClone();
        if (copy.Count > 6)
            copy[6] = (int)Math.Ceiling(stack);
        return copy;
    }
}