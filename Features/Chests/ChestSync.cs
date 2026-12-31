using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json;
using System.Text.Json.Nodes;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Ores;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

// The game scripts the pocket's putting-right rides: the one whose untelling of a thing's cells the origin sweep
// rides (CellsUntold) - wherever the game gives a thing's cells up by its own hand, every cell of its container
// still reading as the thing goes with them - and the one whose putting of a thing on a cell the standing saying
// and the move's end's own ghost check ride (AttachedToCell, RepairPockets forced): whatever the game lays on a
// cell by its own hand, the thing is said seen on it there, and the move that ends with the laying looks every
// cell of the pockets' and the open windows' over once, at once (the patcher makes them hookable).
[assembly: HookScript(nameof(Scripts.scr_item_cells_update))]
[assembly: HookScript(nameof(Scripts.scr_item_attach_to_cell))]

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
//   the player's pockets, else the ground at their feet. Nothing is destroyed for losing its cell - save what stands
//   reading as the cell's rolled word (the word the cell opened with, or one theirs made - by nobody's hand of ours):
//   that is ours to lose, as a window state's is, gone and theirs made, so a cook's word for the cell - the raw thing
//   become cooked, the plain thing salted - leaves no raw second of it behind in our pockets however the two games'
//   tellings of the same item read otherwise (the look one telling keeps in its data where the other's save leaves
//   it out).
// - The host may have it otherwise ("Enable Container Mutex Lock"): only one player has a container open - another
//   player's opening of one that's someone's stops before it starts (the game's own opening skipped, and the game's
//   log tells them who's looking in it); two opening the same one in one breath are settled as ever: the last to
//   close it decides what's in it.
// - Two games taking the same item in the same moment both see it go, and each tells the others (the taking is said
//   with what the cell held). Whoever's slot is the later has their copy taken back off their player - the same rule
//   on both sides, so exactly one copy is left. A swap is said the same way (what it displaced, then what it put in
//   the cell), so two games swapping the same item settle as double-takes do.
// - A fire's cooking window is the host's word, as a tab of the caravan's storage is (see below): a cook takes what
//   the window holds and makes the dish where it stands, and what it did goes to the host, cell by cell - never to
//   another client, and never as the window whole. Two games cooking what one cell held: the host merges one cook
//   first, the other's taking is refused (the thing already gone), and the host's word of the fire - said after every
//   change - takes the second dish back where it still stands as it was made. One ingredient, one dish, whichever
//   game cooked it first by the host's hearing. What the player had already moved on is left alone - the loss is
//   theirs.
// - One just opening it that another has open asks for what's in theirs (WindowRequest) and takes it as it comes
//   (WindowState): what was done to it since it last closed never reached the newcomer, whose window was rolled from
//   the container as its loot_list had it.
// - One roll of a loot container's first opening, in the wilds and in dungeons alike: the roll is each game's own
//   either way (a dungeon's reads the floor counter, which is each game's own; an area's reads the tile's
//   containersSeed, which is not the same word in every game once a tile has respawned, or has not travelled to
//   the game standing on it), so two games' first rolls of one chest disagree - each player carrying their own
//   roll away is the loot in two. Whoever first opens one nobody has opened claims the roll from the host
//   (RollRequest) and, granted (RollGranted), rolls it in their own game as the game opens it, saying what the
//   window opened with back to the host (RollResult); the host takes the first roll said for it - the claim gone
//   stale, a roll said by another hand is answered with the taken one - as the one roll of the chest, made its
//   own and said to everyone (Contents): the first opener's roll is the one loot. A second first open in the same
//   breath never rolls: stopped where it stands, it opens only on the taken roll; a later first open claims it
//   anew and is answered with it (the host's own first open makes the taken roll its container's first, rather
//   than rolling a second loot beside it); and a window opened in the same breath, still standing exactly as it
//   rolled, takes the taken roll into it in place of its own. So no two games ever look in on different loots -
//   and no game of another's has to make the roll (a window of its own here, with all that opening one here does).
//   One the host never grants or takes is given up on and opens here after a moment, its roll said to the host as
//   any open's is, for the host to take if none was taken yet. An opener with no other player in the session rolls
//   alone, as ever - its roll still goes to the host, for whoever comes to the chest after.
// - A chest's kind keeps its open look while another player has it open (its open frame held, its opening and
//   closing frames run as the game's own Step runs them - which reads only whether a window of its stands here,
//   so without this ours reads shut however long they look in it).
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
// Fires to cook at - campfires, firepits, hearths, the caravan's pot (o_campfire_parent) - are the host's, as the
// caravan's storage is: the host holds the one version of a fire (its own cooking window while one is open, else the
// fire's pot, its loot_list). A client cooking says only what it changed, cell by cell with a "seq", to the host
// alone; the host merges that into its version (StashMerge), answers the sender (the seq heard; a taking of a thing
// already gone; a put there was no room for), and says the fire whole to everyone - so every window and every pot
// stands as the host has it the moment it changed, and no client's snapshot is ever a say over it. A client's window
// open on a fire is made to stand as the host's word, cell for cell (TakeStashFromHost's way); the game's own save of
// its window into the fire at the close is the client's own, and the host's word is taken over it. Lighting a fire
// or putting it out is said to the host too, which makes it and says the fire whole: whether the pot's still there
// (taken out, the fire's drawn without it) and whether it's lit are the host's word as well.
// The caravan's storage - its four tabs (caravanStashDataList1-4, the game keeps them in the save data, not in a
// container in the world) - is windows too: many may have it open at once, under a key a tab (caravan_stash_1 and
// on). A tab is the host's. A client says only what it changed (cells emptied and filled, numbered with a "seq"),
// to the host alone; the host merges that into its window of the tab, or its list where it has none (StashMerge),
// answers the sender (the seq heard; any taking of a thing already gone, to be taken back off the player; any put
// there was no room for), and says the tab whole to everyone. A client takes the host's word over its window and
// list, but not while a change of its own is still unanswered: that word was made without it. The host never sends
// cell changes of a tab, only the tab whole. A client's autosort on a tab asks the host to sort it (SortRequest).
// The storage belongs to no place: a trader's window reaches it from a town while the camp, and the others, are
// elsewhere. So its words go under a place of their own (StoragePlace), wherever each player is. And a client holds
// a session with the host before it uses the storage: as a trade or a storage window comes up it asks for all four
// tabs (WindowRequest), and till the host has answered every one no window of the storage stays open here.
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
    // How long, in ms, a claim for a chest's roll stands before another hand may claim it anew, or a roll of
    // another's be let past: the claim must outlive the whole cycle it stands for - the grant, the game's own
    // open, the roll read whole and said to the host - under any lag, so the roll of the one who first opened
    // is the one taken, and not a later hand's said while the first is still making its. A claimant gone for
    // good frees the chest sooner: one that leaves has its claim dropped as it goes (PlayerLeft), and one that
    // stops answering it stands at most this long.
    private const int RollClaimMs = RollWaitMs * 2;
    // The place the storage's words go under (no player's: the storage is reached from anywhere), how long before a
    // session's unanswered tabs are asked again, and how long a press on the camp's storage waits to open.
    private const string StoragePlace = "caravan:storage";
    private const int SessionRetryMs = 2000;
    private const int OpenWaitMs = 5000;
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
    // When the pockets' grid was last put right (RepairPockets).
    private long _pocketsRepairedAt;
    // (A put of an item into, or a take-away of one from, what the player carries this frame (Inventory's
    // OnAdded / OnRemoved, at the hooks below): the ghost check runs at the next Tick, forced past its
    // throttle - the grid as the frame left it, before the throttled look would reach it.)
    private bool _putTaken;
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
    // Chests another player has open, by their instances as last seen on screen: a chest's kind holds its open
    // frame while a window of its stands, and that Step reads only this game's windows - ours has none of theirs,
    // so theirs is kept at its open frame here, frame by frame, while they have it open (SyncOpenLooks).
    private readonly Dictionary<string, Instance> _openLooks = new();
    // Containers another player has opened here: unlocked in our game too (they unlocked or picked it), next time
    // one is seen on screen.
    private readonly HashSet<string> _unlock = new();
    private readonly Dictionary<string, Dictionary<int, (string Json, Instance Slot)>> _baseline = new();
    private readonly Dictionary<string, Dictionary<int, Take>> _takes = new();
    private readonly Dictionary<string, Dictionary<int, int>> _writer = new();
    private readonly Dictionary<string, long> _held = new();
    private readonly Dictionary<string, (string Json, long Stamp)> _owed = new();
    private readonly HashSet<string> _awaiting = new();
    // A loot container whose roll we claimed from the host (a first open of one nobody has opened), and when we
    // asked: our game's open is skipped while we wait - for the grant, or for the taken roll another's claim
    // produced - no roll of ours, no window. Granted, we roll it in our own game and say what the window opened
    // with to the host (RollResult, at the open - a claim's capture, pending till the window reads whole, or
    // taken at its close); the taken roll fills the chest and it opens (near the player, from _rollOpen). One
    // the host never grants or takes is given up on and opens here as the game does alone, its roll said to the
    // host as any first open's is.
    private readonly Dictionary<string, long> _rollAsked = new();
    private readonly List<string> _rollOpen = new();
    // The host granted us the roll of these, and when: ours to roll in our own game at the next open (fresh only -
    // a claim gone stale is claimed anew rather than rolled on a word the host may have given away since).
    private readonly Dictionary<string, long> _rollClaimed = new();
    // Rolls of ours to say to the host (a claim's capture, at its open or - the window shut before it read whole -
    // at its close, from what the close saved).
    private readonly HashSet<string> _rollCapturePending = new();
    private readonly HashSet<string> _rollCaptureClosed = new();
    // Rolls asked for and given up on (no grant, no taken roll, in the wait): the next open here is let through to
    // our own game's roll, not asked again - asking again would shut the chest for good wherever no answer could
    // come. Cleared as players come together, to ask anew then.
    private readonly HashSet<string> _rollGivenUp = new();
    // The host's: the rolls claimed of it (by key of place and container: claimers in any place, its own included)
    // and the roll taken for each (its contents and stamp) - the first roll said for a chest is its one roll,
    // said to everyone; a roll said after stands answered with the taken one, never taken over it.
    private readonly Dictionary<string, (int Slot, long At)> _rollClaims = new();
    private readonly Dictionary<string, (string Json, long Stamp)> _rollCanonical = new();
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
    // The host's words of the caravan's storage's shut tabs, kept till a window of their tab opens: a word said
    // to a shut tab is not made into the game's list then and there - making the list whole is the game's
    // rebuilding of every item of the tab, and the host says every tab every 15 s and on every change, however
    // nobody looks in them. The newest of a tab's words is the one kept (later arrivals replace earlier, as the
    // old making-the-list-whole did), and the kept word is made and rendered at the tab's opening
    // (DrainStashPending, on the load's before).
    private readonly Dictionary<string, string> _stashPending = new();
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
    // The fires to cook at, by key: their contents are the host's word, as a tab of the caravan's storage is
    // (_fireKeys kept as their windows or their fires are seen - the fires of a place are all o_campfire_*).
    private readonly HashSet<string> _fireKeys = new();
    // What our cooks lately made at each fire's window (the cell, the item as it read, when): a put of ours refused
    // by the host that is one of these is let go as the cook's making it was - not moved to our pockets, a second of
    // what another game's cook already made. Kept as long as a race for an item is reckoned.
    private readonly Dictionary<string, List<(int Cell, string Json, long At)>> _cookMade = new();
    // When the host last said every fire's word anew, changed or no (the snapshots made straight for whatever
    // saying a game missed) - said only while a cooking window is open here.
    private long _fireSaidAllAt;
    // A client's session on the storage: whether it's asked for, which tabs the host hasn't said yet, and when they
    // were last asked. The camp's storage pressed, or its tab in a trader's window turned to, before the session
    // stood, to open as it does (and since when) - one waiting to open at a time, the later press's.
    private bool _sessionOpen;
    private readonly HashSet<int> _sessionWaiting = new();
    private long _sessionAskedAt;
    private Instance _openWhenReady;
    private bool _openWhenReadyTab;
    private long _openWhenReadyAt;
    // The storage's words that came while our room was changing, taken once it has; how many others were in the game
    // when we last looked (someone new: the host says the tabs again); and the storage's own frame count.
    private readonly List<(RemotePlayer From, ChestPacket Packet)> _deferred = new();
    private bool _draining;
    private bool _storageWasShared;
    private int _storagePlayers;
    private int _storageFrame;

    public ChestSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld,
        Func<bool> containerMutex)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        _containerMutex = containerMutex;
        session.On<ChestPacket>((sender, packet) => Profiler.Measure(_context, "chests received", () => Receive(sender, packet)));
        session.PlayerLeft += player =>
        {
            foreach (var (_, users) in _inUse)
                users.Remove(player.Slot);
            // (The claims of a hand that left are dropped: its chest's roll is free for the next hand to claim at
            // once, rather than standing the claim's whole time out - the hand is gone, and its roll is not coming.
            // The taken rolls stand: a chest's roll is the chest's, whoever said it.)
            foreach (var (id, claim) in _rollClaims.ToList())
                if (claim.Slot == player.Slot)
                    _rollClaims.Remove(id);
        };
        Containers.OnOpened(context, open => Opened(open.Container, open));
        Containers.OnClosed(context, Closed);
        // Opening a container (its user event 3: its loot rolled the first time, its window made): not one another
        // player has open (the mutex lock, the host's word), and not one nobody has opened - that first roll is
        // one roll for everyone, claimed from the host and made by whoever is granted it (RollBeforeOpen). The
        // containers whose opening is their own user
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
        // so it comes here in hand. Before it reads the pot: the pot shown on the fire first (ShowPot) - the game sets
        // have_pot from which look the fire has, and a client's fire can have its saved pot without the look of it.
        context.OnCode("gml_Object_o_craftingFoodMenu_Other_11",
            before: (menu, _) =>
            {
                ShowPot(menu);
                return false;
            },
            after: (menu, _) =>
            {
                if (!menu.IsNone && Instance.Of(menu.Get("parent")) is { IsNone: false } fire && IsFire(fire))
                    Opened(fire, new OpenContainer(menu));
            });
        // A fire's cooking window: the cook itself (its user event 4 - what the window holds taken, the dish made
        // where it stood). What it did is said the same breath, not at the next look at the window: the host merges
        // it and says the fire whole, and the sooner the word is out the smaller the breath another cook of the same
        // thing can be made in against a stale window (CookDone).
        context.OnCode("gml_Object_o_craftingFoodMenu_Other_14",
            after: (menu, _) => CookDone(menu));
        // The caravan's storage: a tab of it loaded (opened, or another come up), and saved back (closed, or another
        // come up) - the game's one save and one load of them.
        // (The kept words of the shut tabs made the game's list before the load reads it into the window: the tab
        // opens on the host's latest word, computed and rendered in the one breath. See DrainStashPending.)
        context.OnCode("gml_Object_o_stash_inventory_Other_14",
            before: (window, _) => { DrainStashPending(window); return false; },
            after: (window, _) => StashOpened(window));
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
            before: (stash, _) => (_containerMutex() && StashInUseByAnother()) || WaitForStorage(stash));
        // The storage's tab in a trader's window (the categories menu's second tab - its user event 2 makes the
        // storage's window there and of, not by the camp's storage's press): the same keeping of another's hold,
        // and the same waiting - till the session stands, the tab's window is not made here, and made as it does
        // (TickSession) while the menu is still turned to it.
        context.OnCode("gml_Object_o_inventory_categories_menu_Other_12",
            before: (menu, _) => (_containerMutex() && StashInUseByAnother()) || WaitForStashTab(menu));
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
        // The pockets opened (the game's own open routine - its user event 1, which the toggle, a container's
        // window and the ground's click all ride): the grid said over from what stands in it at the moment it's
        // looked at. The hand's moves and swaps leave ghost cell(s) at their origin till the pockets' next
        // putting-right (RepairPockets - throttled, a breath off); this puts them right at once, so the grid
        // reads clean the breath it's opened - what the player finds by opening the bag, cleared by the hand
        // that opens it.
        context.OnCode("gml_Object_o_inventory_Other_11", after: (_, _) => PocketsOpened());
        // The game's own giving of a thing's cells up (the pickup, a quick-shift, the sort - wherever it moves by
        // its own hand): what the untelling leaves reading as the thing is given up too (CellsUntold). The game
        // untells only the rectangle its sprite measures now, and works that measure out again before the
        // untelling wherever it moves (scr_inventory_add's and the sort's event_user(1) first) - so a thing whose
        // measure had changed since it was laid there (a sync-made thing's look settling after it was put in, a
        // stack re-sprited since) untold only its smaller rectangle and left the rest of where it stood reading
        // as it: ghost cell(s) at its origin - occupied, showing empty, nothing put in, moved or taken from them
        // - till the pockets' next putting-right, and in the breath before that, blocking. Whatever measure it
        // was told at, the cells go with it as it moves.
        Scripts.scr_item_cells_update.After(context, CellsUntold);
        // The game's own putting of a thing on a cell (scr_item_attach_to_cell - the drop, the swap's handoff, the
        // loader's and scr_inventory_add's alike - and the sort's and the quick-shift's, which lay by it too) run:
        // the thing is said seen as it stands, its offsets from its cell given up, and it is laid on its cell at
        // once (AttachedToCell) - and the move's end is the ghost check too (RepairPockets, forced past its
        // throttle): a move ends with this attaching, and whatever the move left reading as a gone thing - a ghost
        // cell, taking no put, move or take-away - is put right the breath the thing stands, not at the sweep's
        // next throttled look. scr_inventory_add says all this before it attaches; the drag's drop and the swap's
        // handoff attach with no such saying - so a thing that carried an offset from where it was last laid (an
        // equipment slot's centring, a window's place) stands told in its cells yet drawn away from them, out of
        // the pocket's sight: the ghost - cells occupied by a thing the eye can't find, put right never by the
        // sweep's saying over alone (it stands, it is told, the cells read as theirs). Said here for every attach,
        // so what stands in a cell is drawn on it.
        Scripts.scr_item_attach_to_cell.After(context, call =>
        {
            AttachedToCell(call);
            RepairPockets(true);
        });
        // The player coming to carry an item (StoneForge's Inventory.OnAdded - picked up off the ground, taken
        // out of a window, bought, made, given, put back into the pockets by a sync's word), or an item
        // stopping being theirs (Inventory.OnRemoved - put into a window, dropped, sold, used up, taken off
        // the player by a sync's word), once a frame after the game's done with it: the put's and the
        // take-away's whole run - the game's own last breaths after the attach and all - is then done, and
        // the ghost check runs on the grid as the frame left it (RepairPockets, forced past its throttle,
        // the open windows' with it). The attach's own check (above) looks mid-move, before those breaths,
        // and a take-away only gives up the thing's own cells (CellsUntold) - a ghost the move's ending
        // makes (a swap's handoff, a race's word landing on the move, the game's own code running after the
        // attach) stands till the next throttled look. Both fire per item; the flag makes them one look a
        // frame however many items the put or the take-away moved.
        Inventory.OnAdded(context, _ => _putTaken = true);
        Inventory.OnRemoved(context, _ => _putTaken = true);
    }

    public string DevSummary
        => $"{(_place ?? "-")}: {_inUse.Sum(u => u.Value.Count)} window(s) of others', {_pending.Count} state(s) waiting, {_owed.Count} close(s) not known gone";

    public void Clear()
    {
        ClearPlace();
        ClearStorage();
    }

    // What we kept of the place we were in. The storage's is no place's, and stays (ClearStorage).
    private void ClearPlace()
    {
        _place = null;
        _others = "";
        _sent.Clear();
        _pending.Clear();
        DropPlaced(_inUse);
        _unlock.Clear();
        DropPlaced(_baseline);
        DropPlaced(_rolled);
        DropPlaced(_takes);
        DropPlaced(_writer);
        DropPlaced(_held);
        DropPlaced(_owed);
        _awaiting.RemoveWhere(key => StashTabOf(key) is null);
        DropPlaced(_closedAt);
        _closed.Clear();
        _fireKeys.Clear();
        _cookMade.Clear();
        _fireSaidAllAt = 0;
        DropPlaced(_settling);
        _rollAsked.Clear();
        _rollOpen.Clear();
        _rollGivenUp.Clear();
        _rollClaimed.Clear();
        _rollCapturePending.Clear();
        _rollCaptureClosed.Clear();
        _rollClaims.Clear();
        _rollCanonical.Clear();
        _openLooks.Clear();
    }

    // The caravan's storage's: gone only when we're no longer playing it with anyone.
    private void ClearStorage()
    {
        foreach (string key in Enumerable.Range(1, StashTabs.Length).Select(StashKey))
        {
            _inUse.Remove(key);
            _baseline.Remove(key);
            _rolled.Remove(key);
            _takes.Remove(key);
            _writer.Remove(key);
            _held.Remove(key);
            _owed.Remove(key);
            _awaiting.Remove(key);
            _closedAt.Remove(key);
            _settling.Remove(key);
            _unanswered.Remove(key);
        }
        _stashHeld.Clear();
        _stashPending.Clear();
        _asked.Clear();
        _deferred.Clear();
        EndSession();
        _openWhenReady = default;
        _openWhenReadyTab = false;
        _storageWasShared = false;
        _storagePlayers = 0;
        for (int i = 0; i < _tabLast.Length; i++)
            _tabLast[i] = "";
    }

    private static void DropPlaced<T>(Dictionary<string, T> byKey)
    {
        foreach (string key in byKey.Keys.Where(k => StashTabOf(k) is null).ToArray())
            byKey.Remove(key);
    }

    // ---- the storage, wherever its players are ----

    // Whether the caravan's storage is being played with anyone - wherever they are, and we are.
    private bool StorageShared
        => _session.Connected && _inSharedWorld() && Gm.InGame && _session.Players.Count > 0;

    // A client may use the storage: the host has said every tab since we asked. (The host always may.)
    private bool StorageReady => _session.Slot == 0 || (_sessionOpen && _sessionWaiting.Count == 0);

    private void TickStorage()
    {
        if (!StorageShared)
        {
            // (A loading screen between rooms is no leaving: nothing is forgotten for it.)
            if (_storageWasShared && (!_session.Connected || !_inSharedWorld() || _session.Players.Count == 0))
                ClearStorage();
            return;
        }
        _storageWasShared = true;
        if (Rooms.IsChanging)
            return;
        DrainDeferred();
        if (_session.Players.Count != _storagePlayers)
        {
            _storagePlayers = _session.Players.Count;
            _stashSaidAllAt = 0;                        // (someone's come or gone: the host says every tab anew)
        }
        TickSession();
        if (++_storageFrame % Interval != 0)
            return;
        if (StorageReady && StashOpen() is { } stash)
            Reconcile(stash.Key, stash.Window);
        StashWatch();
    }

    // A client's session: begun as a trade or a storage window comes up (or the camp's storage is pressed, or its
    // tab in a trader's window turned to), ended when none is left. Till it stands, a window of the storage is shut
    // again - the game's own way (its user event 2, as CaravanSync shuts one) - so nothing is sold or stored out of
    // a list the host hasn't spoken for. A press waiting on the session standing (the camp's storage's, or a
    // trader's tab's) is opened as it stands - the camp's storage's near the player, the tab's while the menu is
    // still turned to it.
    private void TickSession()
    {
        if (_session.Slot == 0)
            return;
        long now = Environment.TickCount64;
        if (!_openWhenReady.IsNone && (!_openWhenReady.Exists || now - _openWhenReadyAt >= OpenWaitMs))
        {
            Say("The host didn't answer: the caravan's storage stays shut.");
            _openWhenReady = default;
        }
        if (_openWhenReadyTab && StashTabMenu().IsNone)
            _openWhenReadyTab = false;                       // (The trade gone, or its tab turned away: the ask dropped with it, nothing said.)
        else if (_openWhenReadyTab && now - _openWhenReadyAt >= OpenWaitMs)
        {
            Say("The host didn't answer: the caravan's storage stays shut.");
            _openWhenReadyTab = false;
        }
        List<Instance> windows = Instances.All(GameObjectId.o_stash_inventory);
        bool wanted = !_openWhenReady.IsNone || _openWhenReadyTab || windows.Count > 0
            || Instances.All(GameObjectId.o_trade_inventory).Count > 0;
        if (!wanted)
        {
            if (_sessionOpen)
                EndSession();
            return;
        }
        if (!_sessionOpen)
            BeginSession();
        else if (_sessionWaiting.Count > 0 && now - _sessionAskedAt >= SessionRetryMs)
            AskTabs();
        if (!StorageReady)
        {
            if (windows.Count == 0)
                return;
            foreach (Instance window in windows)
                if (window.Exists)
                    Game.CallBuiltinAs("event_user", window, window, 2);
            Say("Waiting for the host's caravan storage...");
            return;
        }
        if (_openWhenReadyTab)
        {
            _openWhenReadyTab = false;
            Instance menu = StashTabMenu();
            if (!menu.IsNone)
                Game.CallBuiltinAs("event_user", menu, menu, 2);
            return;
        }
        if (_openWhenReady.IsNone)
            return;
        Instance stash = _openWhenReady;
        _openWhenReady = default;
        if (OurPlayer.Instance is { IsNone: false } player
            && Math.Sqrt(Math.Pow(player.Get("x").AsReal - stash.Get("x").AsReal, 2)
                + Math.Pow(player.Get("y").AsReal - stash.Get("y").AsReal, 2)) <= RollOpenReach)
            Game.CallBuiltinAs("event_user", stash, stash, 0);
    }

    // The trader's categories menu with its tab turned to the storage's - the one a press of that tab waits on.
    // None when the trade is gone, or its tab turned to another of the menu's.
    private static Instance StashTabMenu()
    {
        foreach (Instance menu in Instances.All(GameObjectId.o_inventory_categories_menu))
            if (menu.Exists && menu.Get("categoryEvent").AsInt == 2)
                return menu;
        return default;
    }

    private void BeginSession()
    {
        _sessionOpen = true;
        _sessionWaiting.Clear();
        for (int n = 1; n <= StashTabs.Length; n++)
        {
            _sessionWaiting.Add(n);
            // (Whatever we last knew: the host's word is taken over our list, alike or not.)
            _tabLast[n - 1] = "";
            _unanswered.Remove(StashKey(n));
        }
        AskTabs();
        _context.Log("Caravan storage: session asked of the host");
    }

    private void AskTabs()
    {
        _sessionAskedAt = Environment.TickCount64;
        foreach (int n in _sessionWaiting)
        {
            _awaiting.Add(StashKey(n));
            SendPlain(ChestKind.WindowRequest, StashKey(n), 0);
        }
    }

    private void EndSession()
    {
        _sessionOpen = false;
        _sessionWaiting.Clear();
    }

    // The camp's storage pressed on a client before its session stands: not opened yet (the game's code skipped),
    // asked of the host, and opened as the answer comes (TickSession).
    private bool WaitForStorage(Instance stash)
    {
        if (_applying || stash.IsNone || !StorageShared || StorageReady)
            return false;
        _openWhenReady = stash.Persist();
        _openWhenReadyTab = false;
        _openWhenReadyAt = Environment.TickCount64;
        if (!_sessionOpen)
            BeginSession();
        return true;
    }

    // The storage's tab in a trader's window turned to on a client before its session stands: the same waiting -
    // the tab's window (the menu's user event 2, which makes it by no press of the camp's storage) not made here,
    // and made as the answer comes (TickSession), the menu still turned to the tab.
    private bool WaitForStashTab(Instance menu)
    {
        if (_applying || menu.IsNone || !StorageShared || StorageReady)
            return false;
        _openWhenReadyTab = true;
        _openWhenReady = default;
        _openWhenReadyAt = Environment.TickCount64;
        if (!_sessionOpen)
            BeginSession();
        return true;
    }

    private void DrainDeferred()
    {
        if (_deferred.Count == 0)
            return;
        var waiting = _deferred.ToList();
        _deferred.Clear();
        _draining = true;
        try
        {
            foreach (var (from, packet) in waiting)
                Receive(from, packet);
        }
        finally { _draining = false; }
    }

    private static void Say(string message)
        => Game.CallScript("scr_actionsLogAddMessage", default, message);

    public void Tick()
    {
        // (Who's gone says nothing of giving a container up: their holding is dropped, or it would keep everyone
        // out of it for good.)
        foreach (var holders in _inUse.Values)
            holders.RemoveWhere(slot => slot != _session.Slot && _session.Players.All(p => p.Slot != slot));
        foreach (string key in _inUse.Where(u => u.Value.Count == 0).Select(u => u.Key).ToArray())
            _inUse.Remove(key);
        TickStorage();
        // (A put or take-away the frame before: the check now, past the throttle - the grid as the frame
        // left it, whatever the move's ending made. The throttled look stays for what no put or take ends.)
        if (_putTaken)
        {
            _putTaken = false;
            RepairPockets(true);
        }
        else
            RepairPockets();
        string? place = OurPlayer.State()?.Place;
        var here = place == null
            ? new List<int>()
            : _session.Players.Where(p => p.State?.Place == place).Select(p => p.Slot).OrderBy(s => s).ToList();
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || place == null || here.Count == 0 || Rooms.IsChanging)
        {
            if (_place != null)
                ClearPlace();
            return;
        }
        // (A new place, or someone's come or gone: the owner sends its containers afresh; a window of someone who's
        // left goes; and what we closed while they were away is said again, for whoever missed it.)
        SendClosed();
        RollAskedTick();
        SyncOpenLooks();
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
                DropPlaced(_owed);
                DropPlaced(_held);
                _rollAsked.Clear();
                _rollOpen.Clear();
                _rollGivenUp.Clear();
                _rollClaimed.Clear();
                _rollCapturePending.Clear();
                _rollCaptureClosed.Clear();
                _openLooks.Clear();
                _fireKeys.Clear();
                _cookMade.Clear();
            }
            _place = place;
            _others = others;
            _sent.Clear();
            // (Players come together anew: a roll given up on while they were apart may be answered now - ask anew
            // at the next open, rather than rolling here for good.)
            _rollGivenUp.Clear();
            foreach (var (key, users) in _inUse.ToList())
            {
                if (StashTabOf(key) is null)
                    users.RemoveWhere(slot => !here.Contains(slot));
                if (users.Count == 0)
                    _inUse.Remove(key);
            }
            foreach (var (key, owed) in _owed)
                Send(ChestKind.Closed, key, owed.Json, Session.Everyone, owed.Stamp);
            if (_owed.Count > 0)
                _context.Log($"Containers here: {_owed.Count} close(s) of ours said again as players came together");
            // (And the taken rolls of this place the host took while it was elsewhere - a first open made by a
            // player in a place we had not come to: made ours here as we come to it - shut, or open and still as
            // it rolled - so the place's save keeps the one loot, and our own first open of the chest lays it
            // out. Only where nothing newer is held: a close since stands over the roll, as everywhere.)
            if (_session.Slot == 0)
            {
                string prefix = RollKey(_place, "");
                foreach (var (id, taken) in _rollCanonical)
                {
                    if (!id.StartsWith(prefix, StringComparison.Ordinal))
                        continue;
                    string key = id[prefix.Length..];
                    if (taken.Stamp > Held(key))
                        TakeContents(key, taken.Json, taken.Stamp, false, "the taken roll", 0);
                }
            }
            // (And every fire of the place, whole, as players come together: a client's fires are the host's word,
            // and one coming into the place has only what its own saved state gave it - a pot saved empty, or
            // numbers of another game's lists that the load takes out - till the host happens to open the fire.
            // Said from the start, every pot stands as the host has it, and cooking needs no host's hand first.)
            if (_session.Slot == 0 && here.Count > 0)
                foreach (Instance fire in Instances.All(GameObjectId.o_campfire_parent)
                    .Where(f => !f.Get("persistent").AsBool).Where(Shared).ToList())
                {
                    string fireKey = KeyOf(fire);
                    _fireKeys.Add(fireKey);
                    OpenContainer fireWindow = WindowOf(fireKey);
                    SayFire(fireKey, FireWord(fire, fireWindow.Window.IsNone ? null : fireWindow));
                }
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
            TryCaptureRoll(KeyOf(open.Container), open);
            Reconcile(KeyOf(open.Container), open);
        }
        // (A fire's cooking window: its changes said as they are - to the host, or by it as the word whole - and,
        // every 15 s while one is open, the host's word said anew, changed or no: a snapshot that missed a saying -
        // away, joining, one lost on the way - is made straight again, as the storage's tabs are.)
        bool sayFires = _session.Slot == 0 && Environment.TickCount64 - _fireSaidAllAt >= 15000;
        if (sayFires)
            _fireSaidAllAt = Environment.TickCount64;
        foreach (Instance menu in Instances.All(GameObjectId.o_craftingMenu))
        {
            if (menu.IsNone || Instance.Of(menu.Get("parent")) is not { IsNone: false } fire
                || !IsFire(fire) || !Shared(fire))
                continue;
            string fireKey = KeyOf(fire);
            _fireKeys.Add(fireKey);
            var fireOpen = new OpenContainer(menu);
            Reconcile(fireKey, fireOpen);
            if (sayFires)
                SayFire(fireKey, FireWord(fire, fireOpen));
        }
        // (And fires another player is cooking at, with no window of them open here: the host's word of them said
        // anew too - the same snapshot made straight.)
        if (sayFires)
            foreach (string held in _inUse.Keys.Where(k => IsFireKey(k) && WindowOf(k).Window.IsNone).ToList())
                if (FireAt(held) is { IsNone: false } heldFire)
                    SayFire(held, FireWord(heldFire, null));
        // Containers shut here, on screen: what came for them while they were off screen, and the owner's say as it
        // first sees them (one it has opened - one it hasn't is as every game rolls it).
        foreach (Instance container in All())
        {
            if (IsOpen(container))
                continue;
            string key = KeyOf(container);
            if (_inUse.TryGetValue(key, out var holders) && holders.Count > 0 && IsAbstractChest(container))
                _openLooks[key] = container.Persist();   // (another player has it open: its look is kept here)
            if (_unlock.Remove(key))
                TryUnlock(container);
            if (_pending.TryGetValue(key, out var wait))
            {
                _pending[key] = (wait.Json, wait.Stamp, wait.Tries + 1);
                if (Apply(container, wait.Json))
                {
                    _pending.Remove(key);
                    _held[key] = Math.Max(Held(key), wait.Stamp);
                    if (_rollAsked.Remove(key) || _rollGivenUp.Remove(key))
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
            // (A fire is not the place owner's word but the host's: it is said by the host, and taken from the host
            // alone - a fire's contents never go out as the owner's catch-up word.)
            if (owner && _sent.Add(key) && !IsFire(container) && Containers.HasBeenOpened(container) && ContentsOf(container) is { } contents)
            {
                Send(ChestKind.Contents, key, contents, Session.Everyone, Held(key));
                sent++;
                _context.Log($"Containers here: {key} sent as the place's owner has it ({Describe(contents)})");
            }
        }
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
        // (A loot container's first open here - claimed by us, given up on, or let through with no other player in
        // the session to claim it with: what the window opened with is the roll to say to the host, taken below
        // once the window reads whole - the host takes the first roll said for a container as its one roll
        // (AcceptRollResult), whenever and by whoever it was said, so every later open lays out that loot.)
        bool claimedRoll = _rollClaimed.Remove(key);
        bool givenUpRoll = _rollGivenUp.Remove(key);
        bool capture = (claimedRoll || givenUpRoll || !_held.ContainsKey(key))
            && !IsFire(container) && StashTabOf(key) is not > 0;
        if (capture)
            _rollCapturePending.Add(key);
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
            // (A fire's waiting word is the host's version of its pot, taken into the window as the host's word is -
            // and a client's window is settled on the host's word as it opens anyway; what came waiting is no
            // worse than what the host says now.)
            if (IsFire(container))
                _context.Log($"Containers here: {key} had the host's word waiting, let go for the word asked now");
            else
            {
                _context.Log($"Containers here: {key} had news waiting from another game, taken as it opens");
                TakeSnapshot(key, wait.Json, "another game");
            }
        }
        TryCaptureRoll(key, open);
        // (A fire is the host's word, whatever any window holds: a client opening one asks the host for it - not
        // those with a window open, whose snapshots are no say over it - and the host opening one says it whole.)
        if (IsFire(container))
        {
            _fireKeys.Add(key);
            if (_session.Slot != 0)
            {
                _settling[key] = (Environment.TickCount64, "", null);
                _awaiting.Add(key);
                SendPlain(ChestKind.WindowRequest, key, 0);
            }
            else
                SayFire(key, FireWord(container, open));
            return;
        }
        if (_inUse.TryGetValue(key, out var users) && users.Count > 0)
        {
            _awaiting.Add(key);
            foreach (int slot in users)
                SendPlain(ChestKind.WindowRequest, key, slot);
        }
    }

    // A first open's roll to say to the host, once the window reads whole (every slot in it readable as saved -
    // told short of that, the taken roll would lack what is still being made, for good): tried at the open and at
    // every look at the window after, and at the close from what the close saved (Closed) if it shut first.
    private void TryCaptureRoll(string key, OpenContainer open)
    {
        if (!_rollCapturePending.Contains(key))
            return;
        if (WindowItems(open).Count != open.Items().Count(i => i.Slot.Exists))
            return;
        _rollCapturePending.Remove(key);
        CaptureRollResult(key, WindowJson(open));
    }

    // Our roll of a chest, to the host: taken there if it is the first said for it, answered with the taken one
    // if not (AcceptRollResult - ours to do here at once, being the host: no packet of ours comes back to us).
    private void CaptureRollResult(string key, string json)
    {
        _context.Log($"Containers here: {key} rolled here; its roll goes to the host ({Describe(json)})");
        if (_session.Slot == 0)
            AcceptRollResult(0, _place!, key, json);
        else
            Send(ChestKind.RollResult, key, json, 0);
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

    // Before a container opens in a place we share: if nobody has opened it yet - no one at it, no news of it held,
    // the game itself never has - its first roll is one roll for everyone, claimed from the host (RollRequest) and
    // made by whoever is granted it in their own game (RollGranted, then the game's own open - RollOpenTick):
    // the roll is each game's own in the wilds (the tile's containersSeed is not the same word in every game)
    // as in dungeons (the floor counter scr_loot_from_tables reads is each game's own), so a roll of our own
    // where one shared roll ought to be would be a loot of our own, and two first opens in one breath two loots
    // where each game saw its own. The game's own open is skipped (no roll, no window) while the claim is out -
    // granted, ours rolls here and says it to the host (CaptureRollResult); denied or still claimed by another, the
    // taken roll fills the chest and it opens (RollOpenTick); never answered, it is given up on and opens here,
    // its roll said to the host as any first open's is. True skips the game's own code.
    private bool RollBeforeOpen(Instance container)
    {
        if (_applying || _place == null || container.IsNone || !Shared(container) || IsFire(container))
            return false;
        string key = KeyOf(container);
        long now = Environment.TickCount64;
        if (_rollClaimed.TryGetValue(key, out long grantedAt) && now - grantedAt < RollWaitMs)
            return false;                               // (the host granted us its roll: the game's own open rolls it)
        _rollClaimed.Remove(key);
        if (_rollAsked.ContainsKey(key))
            return true;                                // (our claim is out: it stays shut a moment)
        if (_rollGivenUp.Contains(key))
            return false;                               // (given up on: it opens here, rolled as the game does alone)
        if (Containers.HasBeenOpened(container) || _held.ContainsKey(key) || _pending.ContainsKey(key)
            || _awaiting.Contains(key) || (_inUse.TryGetValue(key, out var users) && users.Count > 0))
            return false;                               // (its loot is known already, or someone's at it)
        if (!_session.Players.Any(p => p.Slot != _session.Slot))
            return false;                               // (no other player in the session: the roll is ours alone, as ever)
        if (_session.Slot == 0)
        {
            // (We are the host: our claim is ours to grant - or to refuse, another's claim standing, and wait for
            // the roll it produces as any other asker waits.)
            if (_rollCanonical.TryGetValue(RollKey(_place, key), out var taken))
            {
                // (Its one roll is taken - said by whoever first opened it, perhaps while we were elsewhere: made
                // ours here first, so this open lays that loot out rather than rolling a second one beside it.)
                TakeContents(key, taken.Json, taken.Stamp, false, "the taken roll", 0);
                return false;
            }
            if (!ArbiterClaim(_place, key, 0))
            {
                _rollAsked[key] = now;
                Game.CallScript("scr_actionsLogAddMessage", default, "Its loot is being rolled by the one who claimed it...");
                _context.Log($"Containers here: {key} - first open waits for the claimed roll");
                return true;
            }
            _rollClaimed[key] = now;
            return false;                               // (granted, to ourselves: this click opens and rolls it)
        }
        _rollAsked[key] = now;
        SendPlain(ChestKind.RollRequest, key, 0);
        Game.CallScript("scr_actionsLogAddMessage", default, "Its loot is being rolled by the one who claimed it...");
        _context.Log($"Containers here: {key} - first open claims its roll from the host");
        return true;
    }

    // A claim we asked for that the host never granted, and no taken roll came either (the claimant gone without
    // its roll, or the host silent): given up on - opened here at once (RollOpenTick, through a click's own open,
    // which the given-up word lets through), and rolled as the game does alone, its roll said to the host as any
    // first open's is (taken there if no roll was taken yet). Given up on, it is not claimed again at the next
    // click either: claiming again shut it for good wherever no answer could come.
    private void RollAskedTick()
    {
        if (_rollAsked.Count == 0)
            return;
        long now = Environment.TickCount64;
        foreach (string key in _rollAsked.Where(kv => now - kv.Value >= RollWaitMs).Select(kv => kv.Key).ToList())
        {
            _rollAsked.Remove(key);
            _rollGivenUp.Add(key);
            _rollOpen.Add(key);
            _context.Log($"Containers here: {key} - the host never answered its claim; it opens here");
        }
    }

    // The host's side of a claim (RollRequest): a taken roll is said at once; another's live claim stands (nothing
    // said - its roll is broadcast to everyone when it lands, this asker included, and a claim gone stale is
    // claimed anew from the asker's timeout); otherwise the claim is theirs until it goes stale. No container of
    // ours is asked for any of it: claimed from wherever the asker stands, its chest likely off screen here.
    private void RollClaimed(RemotePlayer from, string place, string key)
    {
        if (_rollCanonical.TryGetValue(RollKey(place, key), out var taken))
        {
            Send(ChestKind.Contents, key, taken.Json, from.Slot, taken.Stamp, place);
            return;
        }
        if (ArbiterClaim(place, key, from.Slot))
            SendPlain(ChestKind.RollGranted, key, from.Slot, place);
    }

    // The host grants a claim of a chest's roll to one hand at a time (fresh only: a claim stands RollClaimMs -
    // longer than any roll it stands for takes under any lag, so the roll of the one who first opened is the one
    // said and taken, and a hand claiming anew waits on it as any asker does; a claimant that leaves has its
    // claim dropped as it goes, and one that stops answering it stands at most that long before it is free for
    // another hand).
    private bool ArbiterClaim(string place, string key, int slot)
    {
        string id = RollKey(place, key);
        long now = Environment.TickCount64;
        if (_rollClaims.TryGetValue(id, out var live) && live.Slot != slot && now - live.At < RollClaimMs)
            return false;
        _rollClaims[id] = (slot, now);
        return true;
    }

    // A roll said to the host (RollResult): the first said for a chest is its one roll - taken, made ours here
    // (in this place; off screen, kept for when it is next on), and said to everyone stamped as any close is. A
    // roll said after, or by a hand the claim is not theirs, stands answered with the taken one (or nothing, the
    // claim's roll still to come) - never taken over it, so two first opens in one breath land on one loot
    // however their clicks crossed.
    private void AcceptRollResult(int fromSlot, string place, string key, string json)
    {
        string id = RollKey(place, key);
        long now = Environment.TickCount64;
        if (_rollCanonical.TryGetValue(id, out var taken))
        {
            Send(ChestKind.Contents, key, taken.Json, fromSlot, taken.Stamp, place);
            _context.Log($"Containers here: {key} - {NameOfSlot(fromSlot)}'s roll came after the chest's was taken; the taken one said again");
            return;
        }
        if (_rollClaims.TryGetValue(id, out var live) && live.Slot != fromSlot && now - live.At < RollClaimMs)
        {
            _context.Log($"Containers here: {key} - {NameOfSlot(fromSlot)}'s roll ignored: {NameOfSlot(live.Slot)} has the claim");
            return;
        }
        long stamp = NewStamp();
        _rollCanonical[id] = (json, stamp);
        _rollClaims.Remove(id);
        _context.Log($"Containers here: {key} roll taken from {NameOfSlot(fromSlot)} ({Describe(json)})");
        if (place == _place)
            TakeContents(key, json, stamp, false, NameOfSlot(fromSlot), null);
        Send(ChestKind.Contents, key, json, Session.Everyone, stamp, place);
    }

    // A place and a container in it, as one key of the host's claims and taken rolls (either place's containers
    // may share a container's own key - an object and a position - so the place rides with it).
    private static string RollKey(string place, string key) => place + "\n" + key;

    private string NameOfSlot(int slot)
        => slot == 0 ? "the host" : _session.Players.FirstOrDefault(p => p.Slot == slot)?.Name ?? "slot " + slot;

    // The roll claimed by us has been granted, or the taken roll has filled the container: opened as the player's
    // click meant to - the game's own open, which lays the rolled (or taken) loot out - near them, and only once.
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
            _context.Log(_rollGivenUp.Contains(key)
                ? $"Containers here: {key} opened here, as the host never answered its claim"
                : _rollClaimed.ContainsKey(key)
                    ? $"Containers here: {key} opened here, as the host granted its roll"
                    : $"Containers here: {key} opened, as the host took the roll");
            Game.CallBuiltinAs("event_user", container, container, 3);
        }
    }

    // Before the caravan's storage is asked for: if another player has any of its tabs open, it stays shut here (the
    // press skipped - no window of it made at all), and we're told who. The storage is one: a tab held keeps all of
    // it, and no second window of it stands anywhere while one does.
    private bool StashInUseByAnother()
    {
        if (!StorageShared)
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
        if (_applying || !StorageShared)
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
        if (_session.Slot == 0 || n < 1 || n > StashTabs.Length || !StorageShared)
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
        // A fire's window shut: the holding given up, plainly (the word carries no contents - a fire's contents are
        // the host's, and a client's save of its window into the fire is no say over them). The host says the fire
        // whole, as the close left it - the game saved the window back into the pot before this.
        if (IsFire(container))
        {
            _fireKeys.Add(key);
            _pending.Remove(key);
            _baseline.Remove(key);
            _rolled.Remove(key);
            _takes.Remove(key);
            _writer.Remove(key);
            _awaiting.Remove(key);
            _settling.Remove(key);
            _cookMade.Remove(key);
            SendPlain(ChestKind.Closed, key);
            if (_session.Slot == 0)
            {
                if (ContentsOf(container) is { } word)
                    SayFire(key, word);
            }
            else
            {
                // (The game saved our window into the pot as it closed - our own snapshot, no say over the host's.
                // The host's word is asked for anew: the pot reads as the host has it again, not as our window
                // left it.)
                _awaiting.Add(key);
                SendPlain(ChestKind.WindowRequest, key, 0);
            }
            return;
        }
        long stamp = NewStamp();
        // (A first open shut before its roll read whole to say: what the close saved is the roll, said below with
        // the close itself (SendClosed).)
        if (_rollCapturePending.Remove(key))
            _rollCaptureClosed.Add(key);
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
            if (_rollCaptureClosed.Remove(key))
                CaptureRollResult(key, contents);
        }
    }

    // A fire lit or put out (by us): the host's word is the fire, so the host says it whole, and a client says only
    // the look and light it changed - to the host, which makes them and says the fire whole. Never the client's items.
    private void Lit(Instance fire)
    {
        if (_applying || _place == null || fire.IsNone || OurPlayer.State()?.Place != _place || !Shared(fire) || IsOpen(fire))
            return;
        string key = KeyOf(fire);
        _fireKeys.Add(key);
        bool lit = fire.Get("image_speed").AsReal != 0;
        if (_session.Slot == 0)
        {
            SayFire(key, FireWord(fire, null));
            // (For #28, a fire's light not reaching the others.)
            _context.Log($"{key} {(lit ? "lit" : "put out")}: said");
            return;
        }
        var light = new JsonObject { ["look"] = PotLook(fire), ["lit"] = lit };
        Send(ChestKind.Contents, key, light.ToJsonString(), 0, NewStamp());
        _context.Log($"{key} {(lit ? "lit" : "put out")}: asked of the host");
    }

    // One of our open windows against what we last knew of it: what changed goes to the others. A cell emptied is
    // said with what it held (a taking, or what a swap displaced), so a game that raced us for it can settle; a cell
    // filled - or changed where it stands, the stack grown by a like one put onto it, a look gone by - is said with
    // what it held, then what it holds. What left a cell here is remembered a moment, so two games taking the same
    // item in the same moment can be settled. (Timed as "chests reconcile" for the profiler, Ctrl+Shift+P.)
    private void Reconcile(string key, OpenContainer open)
        => Profiler.Measure(_context, "chests reconcile", () => ReconcileWork(key, open));

    private void ReconcileWork(string key, OpenContainer open)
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
        // (The window's cells read as their items stand in them - a thing of more cells than one quick-shifted
        // between here and the pockets is said cell by cell by its anchor alone, and a covered cell of it can
        // be left reading as a thing that's gone (unusable, though nothing shows there) or empty under a thing
        // still standing: put right before the look that says what changed, so neither stands.)
        RepairCells(key, open);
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
        if (IsFireKey(key) || StashTabOf(key) is not null)
        {
            // The host's word is the whole (the fire's, the tab's): its own changes it says whole - a fire the moment
            // it changed, so everyone's window and pot stand as it has them - and a client says only what it
            // changed, to the host alone, which merges it and says the whole after.
            if (_session.Slot == 0)
            {
                if (IsFireKey(key))
                    SayFire(key, FireWord(open.Container, open));
                else
                    SayTab(StashTabOf(key)!.Value, WindowJson(open));
            }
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
        else
            Send(ChestKind.Window, key, ops.ToJsonString());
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

    // A fire, whole, from the host to everyone - as the host has it: its cooking window's items while one is open
    // there, else its pot (loot_list); its look (the pot there or not) and whether it's lit. Said after every change
    // the host hears or makes, so every window and every pot stands as the host has it the moment it changed.
    private void SayFire(string key, string word)
    {
        if (_place == null)
            return;
        long stamp = NewStamp();
        _held[key] = Math.Max(Held(key), stamp);
        _owed[key] = (word, stamp);
        Send(ChestKind.Closed, key, word, Session.Everyone, stamp);
    }

    // A fire's word: its pot's contents (its cooking window's while one is open here, else its loot_list), its look
    // (which of its sprites: 0 with the pot) and whether it's lit. The same shape ContentsOf gives a shut fire.
    private static string FireWord(Instance fire, OpenContainer? open)
    {
        var items = new JsonArray();
        if (open is { } window)
        {
            foreach (var (_, json, _) in WindowItems(window))
                items.Add(JsonNode.Parse(json));
        }
        else if (Containers.ContentsJson(fire) is { } saved && JsonNode.Parse(saved) is JsonArray pot)
        {
            foreach (JsonNode? entry in pot)
                items.Add(entry?.DeepClone());
        }
        return new JsonObject
        {
            ["items"] = items,
            ["look"] = PotLook(fire),
            ["lit"] = fire.Get("image_speed").AsReal != 0,
        }.ToJsonString();
    }

    // A fire's pot (its loot_list), the list itself - what the host holds when no window of the fire is open.
    private static DsList? FireList(Instance fire)
        => DsList.From(fire.Get("loot_list")) is { Exists: true } pot ? pot : null;

    // Whether a cell's item is what our cook lately made there - and done with, once matched: one refused put is
    // one cook's making let go.
    private bool CookMade(string key, int cell, string? json)
    {
        if (!_cookMade.TryGetValue(key, out var made))
            return false;
        long now = Environment.TickCount64;
        made.RemoveAll(m => now - m.At >= RaceMs);
        if (JsonNode.Parse(json ?? "null") is not JsonArray mine)
            return false;
        for (int i = 0; i < made.Count; i++)
        {
            if (made[i].Cell != cell || JsonNode.Parse(made[i].Json) is not JsonArray there || !SameItem(mine, there))
                continue;
            made.RemoveAt(i);
            return true;
        }
        return false;
    }

    // A client's changes of a fire's cooking window, merged by the host: into its window of the fire where one is open,
    // else into the fire's pot (its loot_list). The sender is answered first and the fire said whole after, so what it
    // takes next already knows of them. A client's word of the fire whole is no say over the host's version - only
    // these changes, cell by cell, and only as far as each agrees with what the host holds (a taking of a thing
    // already gone is refused, a put with no room comes back).
    private void MergeFireOps(string key, string json, RemotePlayer from)
    {
        if (_place == null || JsonNode.Parse(json) is not JsonArray ops)
            return;
        Instance fire = FireAt(key);
        if (fire.IsNone)
            return;
        OpenContainer open = WindowOf(key);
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
        else if (FireList(fire) is { } pot)
        {
            for (int i = 0; i < pot.Count; i++)
                if (DsList.From(pot[i]) is { Exists: true } entry && entry.ToJsonNode() is JsonArray mine && mine.Count > 0)
                    entries.Add(mine);
        }
        else
            return;
        StashMerge.Result result = StashMerge.Apply(entries, ops, strict: true);
        // (A taking of theirs that's already gone: none of their batch happened - a cook's batch is one thing, and
        // the dish it made is not put anywhere for the raw thing it did not take. The sender is told, and the fire
        // said whole after: its window reads as the host has it, the dish gone, the raw thing back where it stood.)
        if (result.Denied.Count > 0)
        {
            // ("y": the batch was refused whole - a put of it that a cook made is let go, not moved to the pockets,
            // where a put refused for want of room is kept as ever.)
            var refused = new JsonArray { new JsonObject { ["y"] = 1 } };
            foreach (JsonObject op in ops.OfType<JsonObject>())
            {
                if (op["c"] is not { } saidCell || saidCell.GetValueKind() != JsonValueKind.Number)
                    continue;
                if (op["w"] is JsonArray was)
                    refused.Add(new JsonObject { ["c"] = saidCell.DeepClone(), ["x"] = was.DeepClone() });
                if (op["j"] is JsonArray put)
                    refused.Add(new JsonObject { ["c"] = saidCell.DeepClone(), ["r"] = put.DeepClone() });
            }
            if (ops.OfType<JsonObject>().Select(o => o["seq"]).FirstOrDefault(s => s != null) is { } refusedSeq)
                refused.Add(new JsonObject { ["seq"] = refusedSeq.DeepClone() });
            Send(ChestKind.Window, key, refused.ToJsonString(), from.Slot);
            SayFire(key, FireWord(fire, open.Window.IsNone ? null : open));
            _context.Log($"Containers here: {key} - {from.Name}'s changes refused whole ({result.Denied.Count} taking(s) already gone)");
            return;
        }
        var answer = new JsonArray();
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
            RepairCells(key, open);
        }
        else if (FireList(fire) is { } pot && !result.Entries.SequenceEqual(entries, ReferenceEqualityComparer.Instance))
        {
            var merged = new JsonArray();
            foreach (var entry in result.Entries)
                merged.Add(entry.DeepClone());
            if (DsList.FromJson(merged.ToJsonString()) is not { } given)
                return;
            try
            {
                pot.AssignFrom(given);
            }
            finally { given.Destroy(); }
            _context.Log($"{key} pot rewritten, meant: {Describe(merged.ToJsonString())}; reads: {Describe(ContentsOf(fire) ?? "null")}");
        }
        foreach (var (item, cell) in result.NoRoom)
            answer.Add(new JsonObject { ["c"] = cell, ["r"] = item.DeepClone() });
        if (ops.OfType<JsonObject>().Select(o => o["seq"]).FirstOrDefault(s => s != null) is { } seq)
            answer.Add(new JsonObject { ["seq"] = seq.DeepClone() });
        Send(ChestKind.Window, key, answer.ToJsonString(), from.Slot);
        SayFire(key, FireWord(fire, open.Window.IsNone ? null : open));
        _context.Log($"Containers here: {key} - {from.Name}'s changes merged");
    }

    // A fire's word from the host taken here: a window of it open is made to stand as the word has it, cell for cell
    // (TakeStashFromHost's way - what the word lacks is gone, what it has elsewhere is made there), and a shut fire
    // takes it for its pot whole. A client's word of the fire is no say over the host's: only its look and light are
    // heard, and only by the host, which makes them and says the fire whole (a client never hears another's).
    private void ReceiveFireWord(string key, string json, RemotePlayer from)
    {
        if (JsonNode.Parse(json) is not JsonObject word)
            return;
        bool lightOnly = word["items"] is null;
        if (from.Slot != 0)
        {
            if (_session.Slot == 0 && lightOnly)
            {
                Instance fire = FireAt(key);
                if (!fire.IsNone)
                {
                    int look = word["look"]?.GetValue<int>() ?? -1;
                    bool lit = word["lit"]?.GetValue<bool>() ?? false;
                    SetFireLook(fire, look);
                    SetFireLit(fire, lit);
                    OpenContainer mine = WindowOf(key);
                    SayFire(key, FireWord(fire, mine.Window.IsNone ? null : mine));
                    _context.Log($"{key} {(lit ? "lit" : "put out")} as {from.Name} asked");
                }
            }
            else
                _context.Log($"Containers here: {key} - {from.Name}'s word of the fire is no say over the host's, dropped");
            return;
        }
        if (lightOnly)
            return;                                 // (the host never says a fire half)
        string items = word["items"]!.ToJsonString();
        if (WindowOf(key) is { Window.IsNone: false })
            TakeStashFromHost(key, items, from.Slot);
        else if (FireAt(key) is { IsNone: false } fire)
            ApplyFire(fire, json);
        else
            Keep(key, json, NewStamp());
    }

    // A client's changes in its window of a tab not yet looked at, said now.
    private void FlushStash(Instance window)
    {
        if (_applying || _transientStash || !StorageShared || _session.Slot == 0 || !StorageReady || window.IsNone
            || StashTabOn(window) is not (int n and > 0))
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
        // (A fire's contents are the host's word: a client's changes of them go to the host alone, merged there
        // (MergeFireOps) - never straight into another game's window.)
        if (IsFireKey(key))
        {
            _context.Log($"Containers here: {key} - {from.Name}'s {ops.Count} change(s) of a fire's came to a window, dropped");
            return;
        }
        OpenContainer open = WindowOf(key);
        if (open.Window.IsNone)
        {
            // (not open here: the closing tell will settle what's in it)
            _context.Log($"Containers here: {key} - {from.Name}'s {ops.Count} change(s) came with no window open here, dropped");
            return;
        }
        var baseline = Base(key);
        var writers = Writers(key);
        // (Takings before puts, as StashMerge.Apply settles a batch: a batch that takes a thing out and puts a
        // multi-cell thing in over its cells - two quick shift-clicks of ours, said in one look - applied put
        // first would lay the new thing over the old one's covered cells (the game's attach only marks cells
        // standing empty, so the old thing keeps them), and the taking after it would clear the shared cells
        // out from under the new thing: its cells reading empty under its own sprite, free to be overwritten.
        // Taken first, the cells are empty when the put lands on them.)
        foreach (JsonObject op in ops.OfType<JsonObject>().OrderBy(op => op["j"] is null ? 0 : 1))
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
                // (What stands here reading as the cell's rolled word - the word the cell opened with, or one theirs
                // made - is nobody's put of ours: ours to lose, as a window state's is. Theirs says the cell emptied;
                // ours reads otherwise than theirs says it held - the same item, told by the two forms, whose look
                // one game keeps in its data where the other's save leaves it out - and goes, rather than standing
                // on against what theirs made of it next: a cooked thing left raw, a salted thing left plain.)
                else if (was != null && SlotAt(open, cell) is { } stale && Rolled(key).TryGetValue(cell, out string? own)
                    && own != null && SlotJson(stale.Slot) is { } staleJson && SameItemForm(own, staleJson))
                {
                    ItemDestroy(stale.Slot);
                    baseline.Remove(cell);
                    writers.Remove(cell);
                    Rolled(key).Remove(cell);
                    _context.Log($"Containers here: {key} cell {cell}: {stale.Name} was the cell's own word, gone as {from.Name} emptied it");
                }
                continue;
            }
            string saved = item.ToJsonString();
            if (SlotAt(open, cell) is { } held && SlotJson(held.Slot) == saved)
            {
                baseline[cell] = (saved, held.Slot);    // (as they have it already)
                continue;
            }
            // (What stands in the cell: the thing anchored there, or - it being a thing of more cells than one -
            // a thing anchored elsewhere whose covered cells reach into this one. A word for a cell of theirs
            // that ours covers but doesn't anchor in is still a word against ours standing there: left, the put
            // would be laid over ours - its covered cells still reading as ours, ours standing on under it.)
            InventoryItem? there = SlotAt(open, cell) ?? CoveringAt(open, cell);
            int standingCell = there is { } anchored && CellKey(anchored.Slot) is int at ? at : cell;
            if (there is { } standing)
            {
                if (WriterOf(key, standingCell) < from.Slot)
                    continue;                           // (our word of the cell is the earlier slot's: ours stands)
                // (What stands here reading as the cell's rolled word is nobody's put of ours - not relocated for
                // losing the cell, but lost, as a window state's is: gone, and theirs made - one copy, where making
                // way would put a second of what theirs replaced in our pockets. A cook's word for the cell says the
                // raw thing became what theirs holds; the raw thing here is the word, not a keeping of ours.)
                if (Rolled(key).TryGetValue(standingCell, out string? word) && word != null
                    && SlotJson(standing.Slot) is { } standingJson && SameItemForm(word, standingJson))
                {
                    ItemDestroy(standing.Slot);
                    baseline.Remove(standingCell);
                    writers.Remove(standingCell);
                    Rolled(key).Remove(standingCell);
                    _context.Log($"Containers here: {key} cell {standingCell}: {standing.Name} was the cell's own word, gone as {from.Name}'s stands");
                }
                // Ours makes way for theirs: another cell of this window, else the pockets, else the ground - it is
                // not destroyed for losing the cell. As it moved, our next look at the window says where it went.
                else if (!Relocate(open, key, standing, from.Name, cell))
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
                    MoveToCell(wasStanding.Slot, CellAt(open, standingCell));
                }
                _context.Log($"Containers here: couldn't make {NameOf(item)} as {from.Name} has it");
            }
        }
        RepairCells(key, open);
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
        bool placed = false;
        try
        {
            placed = Game.CallScript("scr_inventory_add", default, open.Window, standing.Slot).AsBool;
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
        }
        finally
        {
            // (The pretence is lifted: the cell it left is empty, for what's coming to it; the one it kept holds
            // it. Lifted whatever comes of the move - a move that throws would leave the cells reading as neither
            // empty nor held: a third kind of ghost, taking a put and giving none away.)
            if (!old.IsNone && old.Exists)
                old["itemID"] = -4;
            if (!coming.IsNone && coming.Exists)
                coming["itemID"] = -4;
        }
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

    // The cook at a fire's cooking window done (its user event 4): what it took and made is said at once, not at the
    // next look at the window - the host merges it and says the fire whole the sooner, and the sooner the word is
    // out, the smaller the breath another cook of the same thing can be made in against a stale window.
    private void CookDone(Instance menu)
    {
        try
        {
            if (_applying || _place == null || menu.IsNone
                || Instance.Of(menu.Get("parent")) is not { IsNone: false } fire || !IsFire(fire) || !Shared(fire))
                return;
            string key = KeyOf(fire);
            _fireKeys.Add(key);
            var open = new OpenContainer(menu);
            var before = WindowItems(open).ToDictionary(i => i.Cell, i => i.Json);
            Reconcile(key, open);
            // (What the cook made, cell by cell, kept a moment: a refused put of one is let go, not pocketed.)
            long at = Environment.TickCount64;
            var made = _cookMade.TryGetValue(key, out var list) ? list : _cookMade[key] = new List<(int, string, long)>();
            made.RemoveAll(m => at - m.At >= RaceMs);
            foreach (var (cell, json, _) in WindowItems(open))
                if (!before.TryGetValue(cell, out string? was) || was != json)
                    made.Add((cell, json, at));
        }
        catch (Exception e)
        {
            _context.Log($"Containers here: the cook's saying stopped - {e.Message}");
        }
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
                    && was != null && SameItemForm(was, mineNow.Json);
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
        RepairCells(key, open);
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
        // (A fire's window took the host's word: the pot it brought is shown as the game shows one it opened with -
        // the fire's look and the menu's have_pot, set by the game from the pot the fire had then, before the word
        // made it stand here.)
        if (IsFireKey(key) && FireAt(key) is { IsNone: false } shown)
        {
            bool pot = HasPot(open);
            if (pot)
                SetFireLook(shown, 0);
            if (open.Window.Exists && !open.Window.Get("is_static_pot").AsBool)
                open.Window.Set("have_pot", pot);
        }
        RepairCells(key, open);
    }

    // A client's changes of a tab, merged by the host: into its window of the tab where one is open, else into its
    // list. The sender is answered first and the tab said whole after, so what it takes next already knows of them.
    private void ApplyStashOps(string key, int n, string json, RemotePlayer from)
    {
        if (!StorageShared || JsonNode.Parse(json) is not JsonArray ops)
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
            RepairCells(key, open);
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
        bool refusedWhole = answer.OfType<JsonObject>().Any(o => o["y"] is not null);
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
                else if (take.Slot.Exists && Instances.All(GameObjectId.o_trade_inventory)
                    .Any(trader => trader.Equals(Instance.Of(take.Slot.Get("owner")))))
                {
                    // (Sold before the host's answer: the trader is not left a second of it. What was paid stays.)
                    ItemDestroy(take.Slot);
                    _context.Log($"{take.Name} was already gone from {key} - taken back from the trader; its price was paid");
                }
                else
                    _context.Log($"{take.Name} was already gone from {key} - ours has moved on, left alone");
            }
            else if (op["r"] is JsonArray refused && !open.Window.IsNone && SlotAt(open, cell) is { } standing
                && JsonNode.Parse(SlotJson(standing.Slot) ?? "null") is JsonArray mine && SameItem(mine, refused))
            {
                Base(key).Remove(cell);
                // (A fire's refused put that was a cook's making is let go - the cook it came from didn't happen
                // as the host heard it, and the host's word has the fire as it stands; moved to our pockets it would
                // be a second of what another game's cook already made. Any other refused put comes back to us -
                // one refused for want of room as much a cook's dish as any, kept.)
                if (refusedWhole && IsFireKey(key) && CookMade(key, cell, SlotJson(standing.Slot)))
                {
                    ItemDestroy(standing.Slot);
                    _context.Log($"Containers here: {standing.Name} was our cook's making, refused by {key} - let go");
                }
                else
                {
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

    // Two tellings of one item in the two forms (see SameItem), with the same data aside from the look in
    // the data (i_index) and the name every save leaves out (Name), told or not told. The
    // look is the one telling that moves under an item nobody touched: the game's Step re-derives it from
    // the item's duration tier at every frame, against the index shift the container's own loader never
    // restores, so a piece of equipment loaded from a loot list reads otherwise a few frames after the
    // window opened than it read as it opened - by nobody's hand of ours, and still the cell's rolled word.
    // A thing of another kind's data, or the same kind changed (a cook's, a repair's), reads otherwise
    // here too, so what stands is no word of the cell's to lose on this alone.
    private static bool SameItemForm(string a, string b)
    {
        if (a == b)
            return true;
        try
        {
            if (JsonNode.Parse(a) is not JsonArray x || JsonNode.Parse(b) is not JsonArray y || !SameItem(x, y))
                return false;
            JsonObject? dx = x.Count > 1 ? x[1] as JsonObject : null;
            JsonObject? dy = y.Count > 1 ? y[1] as JsonObject : null;
            if (dx is null || dy is null)
                return dx is null && dy is null;
            foreach (var (k, v) in dx)
            {
                if (k is "i_index" or "Name")
                    continue;
                if (!dy.TryGetPropertyValue(k, out JsonNode? w) || !JsonSame(v, w))
                    return false;
            }
            foreach (var (k, _) in dy)
            {
                if (k is "i_index" or "Name")
                    continue;
                if (!dx.ContainsKey(k))
                    return false;
            }
            return true;
        }
        catch (Exception)
        {
            return false;
        }
    }

    // Two tellings of one value: the same kind, a number by its value (the two forms write a whole number
    // now as 1, now as 1.0), an object by its keys whatever their telling order.
    private static bool JsonSame(JsonNode? a, JsonNode? b)
    {
        if (a is null || b is null)
            return a is null && b is null;
        if (a is JsonObject oa && b is JsonObject ob)
        {
            if (oa.Count != ob.Count)
                return false;
            foreach (var (k, v) in oa)
                if (!ob.TryGetPropertyValue(k, out JsonNode? w) || !JsonSame(v, w))
                    return false;
            return true;
        }
        if (a is JsonArray aa && b is JsonArray ab)
        {
            if (aa.Count != ab.Count)
                return false;
            for (int i = 0; i < aa.Count; i++)
                if (!JsonSame(aa[i], ab[i]))
                    return false;
            return true;
        }
        if (a.GetValueKind() == JsonValueKind.Number && b.GetValueKind() == JsonValueKind.Number)
            return a.GetValue<double>() == b.GetValue<double>();
        return a.GetValueKind() == b.GetValueKind() && a.ToJsonString() == b.ToJsonString();
    }

    // The first cell of a window that stands empty (none: -1) - where a word's placeless thing goes. Empty
    // means no thing anchored there and no bigger thing's covered cells over it: a covered cell asked for
    // would lay the thing over the bigger one's cells, the two standing in one place.
    private static int FirstEmptyCell(OpenContainer open)
    {
        for (int cell = 0; cell < 1024; cell++)
        {
            if (CellAt(open, cell).IsNone)
                break;
            if (CoveringAt(open, cell) is null)
                return cell;
        }
        return -1;
    }

    // Another game just opened it and wants what we have: our window if it's open here, else what we closed it with
    // (a moment ago - enough to beat their open by a breath).
    private void AnswerWindow(RemotePlayer to, string key)
    {
        OpenContainer open = WindowOf(key);
        // (A fire's word is the host's alone: whoever asks of one, the host answers with the fire whole - its
        // window's items while one is open there, else its pot, with its look and light.)
        if (IsFireKey(key))
        {
            if (_session.Slot != 0)
                return;
            Instance fire = FireAt(key);
            if (fire.IsNone)
                return;
            Send(ChestKind.WindowState, key, FireWord(fire, open.Window.IsNone ? null : open), to.Slot);
            _context.Log($"Containers here: {key} answered to {to.Name} (the fire whole)");
            return;
        }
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

    // A shut tab's kept word made the game's list, before the game's own load reads the list into the window
    // (the drain rides the load's before): the tab opens on the host's latest word - the words that waited for
    // the opening made and rendered in the one breath, as the old making-the-list-whole-while-shut did, once
    // however many were said meanwhile. The newest kept is the one made (later arrivals replaced earlier ones as
    // they came). Runs on every load of every tab - the storage's opening, a tab come up, the game's own keeping
    // of an open one - and stands aside for the window made for a moment (its making is no opening: SortStashTab).
    private void DrainStashPending(Instance window)
    {
        if (_applying || _transientStash || !StorageShared || window.IsNone
            || StashTabOn(window) is not (int n and > 0))
            return;
        string key = StashKey(n);
        if (!_stashPending.TryGetValue(key, out string? kept))
            return;
        _stashPending.Remove(key);
        if (StashList(n) is not { } list || DsList.FromJson(kept) is not { } given)
        {
            _context.Log($"{key} - the word kept for it could not be made, given up on");
            return;
        }
        try
        {
            list.AssignFrom(given);
        }
        catch (Exception e)
        {
            // (The load goes on with the list as it stands rather than break the tab's opening: the host says the
            // tab anew every 15 s, and the word is kept again then.)
            _context.Log($"{key} - the word kept for it could not be made ({e.Message}) - the tab opens as it stands");
        }
        finally { given.Destroy(); }
        // (As the list reads back, not as it was sent - ReceiveStash's own rule, kept here: a copy that reads
        // otherwise than its telling would stand as a change of its own and be sent back - the same news for
        // ever between us.)
        _tabLast[n - 1] = TabJson(list) ?? kept;
        _context.Log($"{key} made as the host has it, at its window's opening");
    }

    // A tab of the caravan's storage just loaded (opened, or another come up): those at it are told, its start is
    // noted, and those with it open are asked what's in theirs (what they did since their last save never reached us).
    private void StashOpened(Instance window)
    {
        if (_applying || !StorageShared || window.IsNone || StashTabOn(window) is not (int n and > 0))
            return;
        // (A window of the tab made for a moment - a sort asked of the host - loads and saves it without anyone
        // holding the storage: nothing of holding is said for it, and nothing asked of those at it.)
        if (_transientStash)
            return;
        // (Not ours to use yet: no holding said, and the window is shut at the next tick - TickSession.)
        if (!StorageReady)
            return;
        string key = StashKey(n);
        // (Which of the game's windows it is, and whether a trader's is up: the storage as a trade reaches it.)
        _context.Log($"Caravan storage: window {Gm.ObjectGetName(window.Get("object_index").AsInt)}, trading: {Instances.All(GameObjectId.o_trade_inventory).Count > 0}");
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
        if (_applying || _transientStash || !StorageShared || window.IsNone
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
    // it stands as the word has it, cell for cell (TakeStashFromHost), and a client's window shut keeps the word
    // till a window of the tab opens (DrainStashPending), then takes it for its list whole. The host hears a
    // client's word only cell by cell, and only as far as each cell's word agrees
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
        // nothing to keep: the list stands as that word, whatever waits of a time before it, and the same word
        // waiting would be made again for nothing, each little while.)
        if (json == _tabLast[n - 1])
        {
            _stashPending.Remove(key);
            return;
        }
        if (Unanswered(key))
            return;
        // (A shut tab's word is kept, not made: making the list whole is the game's rebuilding of every item of
        // the tab, and the host says every tab every 15 s and on every change, however nobody looks in them. The
        // newest of a tab's words waits - later arrivals replace earlier, as the old making-the-list-whole did -
        // and is made and rendered at the tab's opening: DrainStashPending, on the load's before.)
        if (_stashPending.TryGetValue(key, out string? kept) && kept == json)
            return;
        _stashPending[key] = json;
        _context.Log($"{key} as {from.Name} has it, kept till its window opens");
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
            if (_applying || _session.Slot == 0 || !StorageShared
                || StashTabOn(StashWindowOf(button)) is not (int n and > 0))
                return false;
            if (!StorageReady)
                return true;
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
            if (_applying || _session.Slot != 0 || !StorageShared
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

    // A fire as the host has it: its pot's contents, its look (the pot there or not), lit or out.
    private bool ApplyFire(Instance fire, string json)
    {
        if (JsonNode.Parse(json) is not JsonObject state || state["items"] is not JsonArray items
            || !Containers.SetContents(fire, items.ToJsonString()))
        {
            _context.Log($"Containers here: couldn't make {KeyOf(fire)} as the host has it");
            return false;
        }
        // (The items the game's loading made are lists of ours, held in the pot by their numbers - not owned by
        // it. Marked as the game's own save of a pot marks them, so the pot keeps them as the items they are when
        // it's written into a save, and a room change doesn't leave it holding numbers of nothing.)
        if (FireList(fire) is { } pot)
            for (int i = 0; i < pot.Count; i++)
                if (!pot.IsList(i) && !pot.IsMap(i) && DsList.From(pot[i]) is { Exists: true })
                    Game.CallBuiltin("ds_list_mark_as_list", pot.Id, i);
        SetFireLook(fire, state["look"]?.GetValue<int>() ?? -1);
        SetFireLit(fire, state["lit"]?.GetValue<bool>() ?? false);
        return true;
    }

    // A fire's look set: which of its sprites it has (0 with its pot, 1 without; -1, none).
    private static void SetFireLook(Instance fire, int look)
    {
        if (fire.IsNone)
            return;
        using GmArray? looks = fire.Get("sprite_array").AsArray;
        if (looks != null && look >= 0 && look < looks.Length && fire.Get("sprite_index").AsReal != looks[look].AsReal)
        {
            fire["sprite_index"] = looks[look];
            Game.CallScript("scr_set_hl", fire);
        }
    }

    // A fire lit or put out here: its step does the rest (light, sound, smoke) - as lighting it does.
    private static void SetFireLit(Instance fire, bool lit)
    {
        if (fire.IsNone || lit == (fire.Get("image_speed").AsReal != 0))
            return;
        fire["image_speed"] = lit ? 0.8 : 0;
        if (!lit)
            fire["image_index"] = 0;
    }

    // The pot a fire's dish of it holds shown before its cooking menu reads it: the menu sets have_pot from which
    // of the fire's looks it has (o_craftingFoodMenu's user event 1), and the fire's own alarm that does that runs
    // at its creation - before a saved pot is loaded into it, in a room coming back. A client's fire is the host's
    // by word alone, so nothing else would ever put the look right: the pot in the pot list, the fire drawn without
    // it, and no dish cooked with it till the host happens to open the fire.
    private static void ShowPot(Instance menu)
    {
        if (menu.IsNone || Instance.Of(menu.Get("parent")) is not { IsNone: false } fire || !IsFire(fire))
            return;
        if (PotLook(fire) != 0 && HasPot(fire))
            SetFireLook(fire, 0);
    }

    // Whether a fire's pot holds a pot - the items a cooking window loads, o_inv_pot and its kinds (as the game's
    // own alarm asks it).
    private static bool HasPot(Instance fire)
    {
        if (FireList(fire) is not { } pot)
            return false;
        for (int i = 0; i < pot.Count; i++)
            if (DsList.From(pot[i]) is { Exists: true } item && item.Count > 0)
                if (item[0] is { Kind: GmKind.String } name
                    && (name.AsString == "o_inv_pot" || name.AsString.StartsWith("o_inv_pot_", StringComparison.Ordinal)))
                    return true;
        return false;
    }

    // Whether a window's items hold a pot (the saved item's own name, as the game's alarm reads it).
    private static bool HasPot(OpenContainer open)
        => WindowItems(open).Any(item =>
            JsonNode.Parse(item.Json) is JsonArray entry && entry.Count > 0
            && entry[0] is JsonValue value && value.TryGetValue(out string name)
            && (name == "o_inv_pot" || name.StartsWith("o_inv_pot_", StringComparison.Ordinal)));

    // ---- network ----

    // (A place another than ours is the host's, speaking for a claimer's place: its packet rides under that place,
    // where its players will take it.)
    private void Send(ChestKind kind, string key, string json, int to = Session.Everyone, long stamp = 0, string? place = null)
        => _session.Send(new ChestPacket(PlaceFor(key, place), key, kind, stamp, JoinCompression.Compress(json)), to);

    // The place a word rides under: the storage's own for its tabs, else the one named, else ours.
    private string PlaceFor(string key, string? place)
        => StashTabOf(key) is not null ? StoragePlace : place ?? _place!;

    // News with nothing in it to take: that one's open, or asking for what's in another's.
    private void SendPlain(ChestKind kind, string key, int to = Session.Everyone, string? place = null)
        => _session.Send(new ChestPacket(PlaceFor(key, place), key, kind, 0, Array.Empty<byte>()), to);

    // Another player opened it: its instance here, kept for its look (below) - found on screen now, or next time
    // the few-frames scan sees it (off screen here, it is not drawn and nothing asks of it yet).
    private void CacheOpenLook(string key)
    {
        Instance container = All().FirstOrDefault(c => KeyOf(c) == key);
        if (!container.IsNone && IsAbstractChest(container))
            _openLooks[key] = container.Persist();
    }

    // A chest another player has open, as its game keeps it while a window of its stands: its kind's Step runs
    // its sprite to its open frame (3) and holds it there while a window of its is up here, and runs it back
    // through its closing frames to its shut frame (0) once shut - it reads only this game's windows, so a
    // chest opened by another player reads shut here however long they look in it. Kept at its open frame here,
    // every frame (its instance kept between scans, culled it is not drawn and is left): its opening frames run
    // as the game starts them, and its closing needs nothing - let go as they shut it, its own Step runs it
    // back to shut as theirs shut. Runs every frame, not every few: let to the few-frames scan, frames between
    // would show its closing ones, the lid coming down and up again while they look in it.
    private void SyncOpenLooks()
    {
        if (_openLooks.Count == 0)
            return;
        List<string>? done = null;
        foreach (var (key, container) in _openLooks)
        {
            if (!_inUse.TryGetValue(key, out var holders) || holders.Count == 0)
            {
                (done ??= new List<string>()).Add(key);
                continue;
            }
            if (container.IsNone || !container.Exists)
                continue;                       // (culled or gone here: not drawn, nothing asks of it yet)
            double frame = container.Get("image_index").AsReal;
            if (frame >= 3)
            {
                container["image_index"] = 3;
                container["image_speed"] = 0;
            }
            else if (frame == 0 && container.Get("image_speed").AsReal == 0)
                container["image_speed"] = 0.5; // (its opening, as the game starts it)
        }
        if (done != null)
            foreach (string key in done)
                _openLooks.Remove(key);
    }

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
        // (A claim or a roll said to the host is the host's to take from any place its players are in - the
        // claimer's place need not be ours; everything else is for the place we are in.)
        bool arbiter = _session.Slot == 0 && packet.Kind is ChestKind.RollRequest or ChestKind.RollResult;
        // (The storage's words are taken wherever we and their sender are. One that comes while our room changes
        // waits, in the order it came: a client's change dropped here would be lost to the tab for good.)
        bool storage = StashTabOf(packet.Key) is not null;
        if (storage)
        {
            if (!_session.Connected || !_inSharedWorld())
                return;
            if (!Gm.InGame || Rooms.IsChanging || (!_draining && _deferred.Count > 0))
            {
                _deferred.Add((from, packet));
                return;
            }
        }
        else if (!Gm.InGame || Rooms.IsChanging || (!arbiter && OurPlayer.State()?.Place != packet.Place))
            return;
        // (A tab of the caravan's storage is said whole again and again - the host's word said anew whether it
        // changed or no - and its own ways log what's taken of it; the word's mere arrival is nothing to say.)
        if (packet.Data.Length > 0 && packet.Kind is ChestKind.Closed or ChestKind.Contents or ChestKind.WindowState
            && StashTabOf(packet.Key) is not > 0)
            _context.Log($"Containers here: {packet.Key} {packet.Kind} from {from.Name}, stamp {packet.Stamp} (held {Held(packet.Key)})");
        // (Opened, closed or said by another: it's unlocked in their game - so in ours. The owner's Contents: it
        // has opened it, so the same. A claim, a grant and a roll said say nothing of opening: no one has (the
        // opening itself comes as Opened, or the taken roll as Contents).)
        if (!storage && packet.Kind is not (ChestKind.RollRequest or ChestKind.RollGranted or ChestKind.RollResult))
            _unlock.Add(packet.Key);
        switch (packet.Kind)
        {
            case ChestKind.Opened:
                Use(packet.Key).Add(from.Slot);
                CacheOpenLook(packet.Key);
                return;
            case ChestKind.WindowRequest:
                AnswerWindow(from, packet.Key);
                return;
            case ChestKind.SortRequest:
                SortAsked(from, packet.Key);
                return;
            case ChestKind.RollRequest when _session.Slot == 0:
                RollClaimed(from, packet.Place, packet.Key);
                return;
            case ChestKind.RollRequest:
                return;                                 // (a claim is the host's to take, nobody else's)
            case ChestKind.RollGranted:
                if (_rollAsked.Remove(packet.Key))
                {
                    _rollClaimed[packet.Key] = Environment.TickCount64;
                    _rollOpen.Add(packet.Key);
                }
                return;
            case ChestKind.RollResult when _session.Slot == 0:
                AcceptRollResult(from.Slot, packet.Place, packet.Key, JoinCompression.Decompress(packet.Data));
                return;
            case ChestKind.RollResult:
                return;                                 // (a roll said is the host's to take, nobody else's)
            case ChestKind.WindowState:
                if (!_awaiting.Remove(packet.Key))
                {
                    _context.Log($"Containers here: {packet.Key} - {from.Name}'s window state came unwanted, dropped");
                    return;
                }
                string state = JoinCompression.Decompress(packet.Data);
                if (StashTabOf(packet.Key) is int stashTab)
                {
                    ReceiveStash(packet.Key, stashTab, packet.Stamp, state, from);
                    if (from.Slot == 0 && _sessionWaiting.Remove(stashTab) && _sessionWaiting.Count == 0)
                        _context.Log("Caravan storage: session stands, every tab as the host has it");
                }
                else if (IsFireKey(packet.Key))
                    ReceiveFireWord(packet.Key, state, from);
                else
                    TakeSnapshot(packet.Key, state, from.Name, from.Slot);
                return;
            case ChestKind.Window:
                // A tab of the caravan's storage, or a fire: a client's changes are the host's to merge; the host's
                // only word cell by cell is its answer to ours.
                if (IsFireKey(packet.Key))
                {
                    if (_session.Slot == 0)
                        MergeFireOps(packet.Key, JoinCompression.Decompress(packet.Data), from);
                    else if (from.Slot == 0)
                        StashAnswered(packet.Key, JoinCompression.Decompress(packet.Data));
                    return;
                }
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
            // (A fire's word, as a tab's, carries contents on every saying - the host's - and says nothing of who
            // holds it: only a word without contents is its holding given up.)
            if ((packet.Data.Length == 0) == (StashTabOf(packet.Key) is > 0 || IsFireKey(packet.Key))
                && users.Remove(from.Slot) && users.Count == 0)
                _inUse.Remove(packet.Key);
        }
        // A fire: the host's word is the fire - its pot's contents, its look, its light - and stands whatever the
        // stamps say (a stamp is told by each game's own clock). A client's word of it is no say over the host's:
        // what it did with its window open came before it, cell by cell, heard by the host alone (MergeFireOps).
        if (IsFireKey(packet.Key))
        {
            if (packet.Data.Length > 0)
                ReceiveFireWord(packet.Key, JoinCompression.Decompress(packet.Data), from);
            return;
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
        TakeContents(packet.Key, json, packet.Stamp, packet.Kind == ChestKind.Closed, from.Name, from.Slot);
    }

    // News of a container's contents made true here: now, if it is on screen and shut here; else when it is
    // (kept). One open here takes a closer's state into its window instead (their closing is newer than what our
    // window was rolled from); a taken roll said while ours is open - their loot_list, older than our window's
    // changes - is only its stamp taken, unless our window still stands exactly as it rolled: opened in the same
    // breath as the first opener's, no hand of ours on it yet, the taken roll is the first roll and ours makes
    // way for it in the window, so no game looks in on a second loot of its own. A chest whose taken roll this
    // is opens in our hands (from _rollOpen).
    private void TakeContents(string key, string json, long stamp, bool snapshotIfOpen, string who, int? fromSlot)
    {
        Instance found = All().FirstOrDefault(c => KeyOf(c) == key);
        if (found.IsNone)
        {
            Keep(key, json, stamp);
            return;
        }
        if (IsOpen(found) && !IsFire(found))
        {
            if (snapshotIfOpen)
            {
                _context.Log($"Containers here: {key} is open here - {who}'s close taken into the window");
                TakeSnapshot(key, json, who, fromSlot);
            }
            else if (StillAsRolled(key))
            {
                _context.Log($"Containers here: {key} is open here as it rolled - {who}'s taken roll taken into the window");
                TakeSnapshot(key, json, who, fromSlot);
                _rollCapturePending.Remove(key);   // (our own roll of it is no longer ours to say: the taken one stands)
            }
            _held[key] = Math.Max(Held(key), stamp);
            return;
        }
        if (Apply(found, json))
        {
            _held[key] = Math.Max(Held(key), stamp);
            if (_rollAsked.Remove(key) || _rollGivenUp.Remove(key))
                _rollOpen.Add(key);
            _context.Log($"Containers here: {key} made as {who} has it ({Describe(json)})");
        }
        else
            Keep(key, json, stamp);
    }

    // Whether our open window of a container stands exactly as it opened: every item in it the rolled word of its
    // cell (the look in its telling aside), nothing taken from it or put in it by hand. A window nobody has
    // touched yet - its first roll, still ours alone to lose.
    private bool StillAsRolled(string key)
    {
        if (!_rolled.TryGetValue(key, out var rolled)
            || (_takes.TryGetValue(key, out var takes) && takes.Count > 0))
            return false;
        OpenContainer open = WindowOf(key);
        if (open.Window.IsNone)
            return false;
        var now = WindowItems(open);
        return now.Count == rolled.Count
            && now.All(n => rolled.TryGetValue(n.Cell, out string? was) && was != null && SameItemForm(was, n.Json));
    }

    // ---- the pieces ----

    // The shared containers on screen here: both kinds, and fires to cook at.
    private static IEnumerable<Instance> All()
        => Instances.All(GameObjectId.c_container).Concat(Instances.All(GameObjectId.c_abstract_chest))
            .Concat(Instances.All(GameObjectId.o_campfire_parent).Where(f => !f.Get("persistent").AsBool)).Where(Shared);

    // A chest of the kind whose lid is its sprite's frames (open at 3, shut at 0 - its Step's own doing, above).
    private static bool IsAbstractChest(Instance container)
        => Gm.ObjectIsAncestor(container.Get("object_index").AsInt, (int)GameObjectId.c_abstract_chest);

    // A fire to cook at (its pot's contents its loot_list).
    private static bool IsFire(Instance container)
        => Gm.ObjectIsAncestor(container.Get("object_index").AsInt, (int)GameObjectId.o_campfire_parent)
            || container.Get("object_index").AsInt == (int)GameObjectId.o_campfire_parent;

    // A key naming a fire to cook at: one of the fires seen here (by key, as their windows or the fires themselves
    // are met), or an o_campfire_* by name - the fires are all of that family.
    private bool IsFireKey(string key)
        => _fireKeys.Contains(key) || key.StartsWith("o_campfire", StringComparison.Ordinal);

    // A fire to cook at by its key - on screen if it's there, else among the culled too (a fire is a room's instance,
    // however far off screen: its pot is still the room's to read). None if there's no such fire here.
    private static Instance FireAt(string key)
    {
        Instance found = All().FirstOrDefault(c => KeyOf(c) == key);
        if (!found.IsNone)
            return found;
        return Instances.All(GameObjectId.o_campfire_parent, includeCulled: true)
            .Where(f => !f.Get("persistent").AsBool)
            .FirstOrDefault(f => KeyOf(f) == key);
    }

    // Open here: its window (a container's), or its cooking window (a fire's: its pot's contents are in it till it closes).
    private static bool IsOpen(Instance container)
        => Containers.IsOpen(container)
            || (IsFire(container) && Instances.All(GameObjectId.o_craftingMenu).Any(m => Instance.Of(m.Get("parent")).Equals(container)));

    // A container in the world (its own loot list) - not a bag the player carries, nor a player's own stash (each
    // player's: o_player_chest), nor an ore vein (OreSync's: c_container's kind to the game, but no container to
    // open - mined out reads as opened here, and its stage is no contents).
    private static bool Shared(Instance container)
        => container.Get("loot_list").Kind == GmKind.Real && Gm.ObjectGetName(container.Get("object_index").AsInt) != "o_player_chest"
            && !OreSync.IsVein(container);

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

    // Whether a slot's covered cells reach the cell named by its container, column and row: its anchor cell
    // and the rectangle its sprite measures from there (cells_x by cells_y, never less than the anchor alone
    // while its size hasn't been told yet - being made). A thing of one cell covers its anchor only.
    private static bool Covers(Instance slot, int container, int column, int row)
    {
        // (A thing being dragged (select) has given its cells up already - scr_item_select untells them at the
        // pick-up - and stands in none until it's dropped: its origin cells are empty for anything laid there.)
        if (slot.Get("select").AsBool || CellContainer(slot) != container)
            return false;
        Instance anchor = Instance.Of(slot.Get("guiParent"));
        if (anchor.IsNone)
            return false;
        int wide = slot.Get("cells_x").AsInt, tall = slot.Get("cells_y").AsInt;
        if (wide < 1)
            wide = 1;
        if (tall < 1)
            tall = 1;
        int atColumn = anchor.Get("column").AsInt, atRow = anchor.Get("row").AsInt;
        return column >= atColumn && column < atColumn + wide && row >= atRow && row < atRow + tall;
    }

    // The item standing in a window's cell (none: no item covers it) - the one anchored there, or a bigger
    // thing anchored elsewhere whose covered cells reach into it. Against SlotAt, which finds a cell's item
    // by its anchor alone: a word for a covered cell is a word against the bigger thing standing there.
    private static InventoryItem? CoveringAt(OpenContainer open, int cell)
    {
        Instance at = CellAt(open, cell);
        if (at.IsNone)
            return null;
        Instance holder = Instance.Of(at.Get("guiParent"));
        int container = holder.IsNone ? -4 : holder.Get("index").AsInt;
        int column = at.Get("column").AsInt, row = at.Get("row").AsInt;
        foreach (InventoryItem item in open.Items())
            if (item.Slot.Exists && Covers(item.Slot, container, column, row))
                return item;
        return null;
    }

    // A window's cells, every container of it, as CellAt finds them one by one.
    private static List<Instance> CellsOf(OpenContainer open)
    {
        var cells = new List<Instance>();
        Instance holder = Instance.Of(open.Window.Get("itemsContainer"));
        if (holder.IsNone || DsList.From(holder.Get("guiChildrenList")) is not { } holders)
            return cells;
        for (int h = 0; h < holders.Count; h++)
        {
            GmValue held = holders[h];
            if (held.Kind != GmKind.Real || held.AsReal < 0)
                continue;
            Instance container = Instance.Of(held);
            if (container.IsNone || DsList.From(container.Get("guiChildrenList")) is not { } list)
                continue;
            for (int i = 0; i < list.Count; i++)
            {
                GmValue found = list[i];
                if (found.Kind != GmKind.Real || found.AsReal < 0)
                    continue;
                Instance cell = Instance.Of(found);
                if (!cell.IsNone)
                    cells.Add(cell);
            }
        }
        return cells;
    }

    // A window's cells reading as the items standing in them: every cell says the thing covering it (the one
    // it already says, where that thing's covered cells reach it), or empty where none does. Cells are said
    // by their items' anchors alone everywhere in this sync - a thing put in or taken out by a word for its
    // anchor only - so a covered cell of a multi-cell thing can be left saying a thing that's gone (a ghost
    // cell: occupied, showing empty, nothing put in, moved or taken from it) or saying nothing under a thing
    // still standing there. Said again here, from the items themselves, whatever way they came or went.
    private void RepairCells(string key, OpenContainer open)
    {
        if (open.Window.IsNone)
            return;
        var standing = new List<(double Id, int Container, int Column, int Row, int Wide, int Tall)>();
        int unseen = 0, misplaced = 0;
        foreach (InventoryItem item in open.Items())
        {
            Instance slot = item.Slot;
            // (A thing being dragged (select) stands in no cells - scr_item_select untold its origin cells at
            // the pick-up - so its cells are not put back under it here: the drop lays it where it's dropped.)
            if (!slot.Exists || slot.Get("select").AsBool || CellKey(slot) is not int cell
                || slot.Get("id") is not { Kind: GmKind.Real } own)
                continue;
            // (A thing made and never told to draw stands in the window unseen - the eye finds no item, the cells
            // read as occupied by one. Here it's left out of what stands, not given up with its cells as in the
            // pockets: a window's things are shared with the others' words, and a thing destroyed here can be
            // made again by the host's word against it - left out, its cells free and the thing stands quiet.)
            if (Unseen(slot))
            {
                unseen++;
                continue;
            }
            Instance anchor = Instance.Of(slot.Get("guiParent"));
            // (A thing that stands and is told in its cells yet is not drawn on them - drawn away from them by an
            // offset it carried from where it was last laid (an equipment slot's centring, a window's place: the
            // drag's drop and the swap's handoff attach with no saying of scr_inventory_add's, so an offset stays) -
            // is the ghost: cells read as its while the eye finds no thing there, put right never by the saying over
            // alone (it stands, it is told, the cells read as theirs). Made to stand and be seen on its cell here
            // (SetStanding), then it stands as its cells say. Only the place is said here, not the seeing: a
            // window's things are shared with the others' words, and a window's own hidden breaths are no ghost's.)
            if (!DrawnOnCell(slot, anchor, false))
            {
                misplaced++;
                SetStanding(slot, anchor);
            }
            int wide = slot.Get("cells_x").AsInt, tall = slot.Get("cells_y").AsInt;
            standing.Add((own.AsReal, cell / 1024, anchor.Get("column").AsInt, anchor.Get("row").AsInt,
                wide < 1 ? 1 : wide, tall < 1 ? 1 : tall));
        }
        int repaired = 0;
        foreach (Instance cell in CellsOf(open))
        {
            if (!cell.Exists || cell.Get("itemID") is not { Kind: GmKind.Real } mark)
                continue;
            Instance holder = Instance.Of(cell.Get("guiParent"));
            if (holder.IsNone)
                continue;
            int container = holder.Get("index").AsInt, column = cell.Get("column").AsInt, row = cell.Get("row").AsInt;
            double? covering = null;
            foreach (var (id, atContainer, atColumn, atRow, wide, tall) in standing)
            {
                if (atContainer != container || column < atColumn || column >= atColumn + wide
                    || row < atRow || row >= atRow + tall)
                    continue;
                if (id == mark.AsReal)
                {
                    covering = id;
                    break;                              // (the thing it already says stands here: kept)
                }
                covering ??= id;
            }
            if (covering is { } over)
            {
                if (mark.AsReal != over)
                {
                    cell["itemID"] = over;
                    repaired++;
                }
            }
            else if (mark.AsReal != -4)
            {
                cell["itemID"] = -4;
                repaired++;
            }
        }
        if (repaired > 0 || misplaced > 0)
        {
            string said = unseen > 0 ? $"; {unseen} thing(s) stood unseen in it, left out of what stands" : "";
            if (misplaced > 0)
                said += $"; {misplaced} thing(s) stood told in their cells yet drawn away from them, made to stand on them";
            _context.Log($"Containers here: {key} - {repaired} cell(s) read as gone or empty under what stands there, put right{said}");
        }
    }

    // The pockets' main grid, said again from the items standing in it, as RepairCells does a container
    // window: a cell of the grid can be left reading as a thing that's gone - occupied, showing empty,
    // nothing put in, moved or taken from it - when an item is picked up out of the pockets at a measure
    // other than the one it was laid there at (its cells untold at the smaller measure), or taken off the
    // player by a word from another game (Revert, a refused put's answer) with its cells untold no better. Or a
    // thing of no owner of ours stands in the grid - a handoff's leftover, a copy a race's word left behind ("it
    // has already moved on"), a thing made and never told: its own telling re-marks its cells whatever the
    // freeing says, and the ghost stands for good, the freeing never lasting. The cell's claim is asked for where
    // no thing standing covers it: a thing of no owner of ours is taken off with its claims (its own game has its
    // copy), a cell saying no number at all is made to say the empty - the game counts any mark that isn't -4 as
    // taken (scr_inventory_cells_get_items).
    // Left alone it stands: the empty cell takes nothing, however often it is asked. Only the grid itself
    // is put right - the equipment slots beside it are not its cells, and a worn thing's cell is an
    // equipment slot's, not the grid's to clear under it. Throttled: the look is a few times a second,
    // and a cell put right here is right until the next move makes another - forced past the throttle at
    // the pockets' opening (PocketsOpened) and at every attach, the end of every move (the attach's hook):
    // a move's own ghost goes the breath the move ends, not at the next throttled look.
    // The same for every open window: a window of our own (a backpack, a bag - no shared reconcile ever
    // looks at it: not shared, and alone here its tick stops before the shared looks), and a shared window
    // while nobody else is here to run them - a thing moved in one at a measure other than the one it was
    // laid there at leaves its old cells reading as gone there too, unusable and un-sorted (the game's own
    // sort untells only the rectangle each thing now measures).
    private void RepairPockets(bool force = false)
    {
        if (!Gm.InGame || Rooms.IsChanging)
            return;
        long now = Environment.TickCount64;
        if (!force && now - _pocketsRepairedAt < 100)
            return;
        _pocketsRepairedAt = now;
        Instance owner = Inventory.Owner;
        foreach (OpenContainer open in Containers.Open())
        {
            if (open.Window.IsNone || open.Container.IsNone || IsFire(open.Container))
                continue;
            // (Ours to put right: a thing we carry opened, or a window whose things stand in cells as the
            // game's do - a trader's goods standing otherwise are left to their own game.)
            bool carried = Instance.Of(open.Container.Get("owner")).Equals(owner);
            InventoryItem[] things = open.Items().ToArray();
            bool hasStanding = things.Any(i => i.Slot.Exists && !i.Slot.Get("select").AsBool
                && CellKey(i.Slot) is not null && i.Slot.Get("id") is { Kind: GmKind.Real });
            // (An empty window's cells saying a thing are all said of a thing that's gone - nothing stands to
            // cover them, so they're said over too, every mark given up: a window's cells left saying a gone
            // thing with no thing to put right them by stand ghosted for good. A window whose things stand
            // otherwise - a trader's goods - is left to their own game.)
            if (!carried && things.Length > 0 && !hasStanding)
                continue;
            RepairCells(KeyOf(open.Container), open);
        }
        if (owner.IsNone)
            return;
        Instance main = Instance.Of(owner.Get("cellsContainer"));
        if (main.IsNone || DsList.From(main.Get("guiChildrenList")) is not { } cells)
            return;
        // (The pockets' own open and seen: then a thing of the grid is seen, and one standing unseen is no
        // thing's right. The closed pockets (the game's closing - active false, the whole panel told unseen and
        // put away) leave every thing unseen and the grid off the screen: there only the place is said of a
        // standing thing, not the seeing.)
        bool pocketsOpen = owner.Get("active").AsBool && owner.Get("visible").AsBool;
        var standing = new List<(double Id, int Column, int Row, int Wide, int Tall)>();
        int repaired = 0, misplaced = 0, purged = 0, unmarked = 0;
        foreach (InventoryItem item in Inventory.Items())
        {
            Instance slot = item.Slot;
            if (!slot.Exists || slot.Get("select").AsBool || CellKey(slot) is null)
                continue;
            Instance anchor = Instance.Of(slot.Get("guiParent"));
            if (anchor.IsNone || !Instance.Of(anchor.Get("guiParent")).Equals(main)
                || slot.Get("id") is not { Kind: GmKind.Real } own)
                continue;
            // (A thing made and never told to draw stands in the grid unseen - the eye finds no item, the cells
            // read as occupied by one: the ghost. Nothing of the grid's making leaves a thing untold - every
            // path tells it as it's made and placed (event_user(1) and (2), scr_inventory_add's, the loader's,
            // the add-item's) - so an untold thing here is no item of the grid's to keep: given up with its
            // cells, and not standing in them.)
            if (Unseen(slot))
            {
                _context.Log($"Containers here: {item.Name} stood unseen in the pockets - a thing the eye can't find, given up with its cells");
                ItemDestroy(slot);
                continue;
            }
            // (A thing that stands and is told in its cells yet is not drawn on them - drawn away from them by an
            // offset it carried from where it was last laid (an equipment slot's centring, a window's place: the
            // drag's drop and the swap's handoff attach with no saying of scr_inventory_add's, so an offset stays),
            // or left unseen while the pockets are open and seen - is the ghost: cells read as its while the eye
            // finds no thing there, put right never by the saying over alone (it stands, it is told, the cells read
            // as theirs). Made to stand and be seen on its cell here (SetStanding), then it stands as its cells
            // say - the thing kept, its cells kept, and the eye finds it at last.)
            if (!DrawnOnCell(slot, anchor, pocketsOpen))
            {
                _context.Log($"Containers here: {item.Name} stood in the pockets told in its cells yet not drawn on them - made to stand on them, its cells kept");
                misplaced++;
                SetStanding(slot, anchor);
            }
            int wide = slot.Get("cells_x").AsInt, tall = slot.Get("cells_y").AsInt;
            standing.Add((own.AsReal, anchor.Get("column").AsInt, anchor.Get("row").AsInt,
                wide < 1 ? 1 : wide, tall < 1 ? 1 : tall));
        }
        for (int i = 0; i < cells.Count; i++)
        {
            GmValue found = cells[i];
            if (found.Kind != GmKind.Real || found.AsReal < 0)
                continue;
            Instance cell = Instance.Of(found);
            if (cell.IsNone || !cell.Exists)
                continue;
            if (cell.Get("itemID") is not { Kind: GmKind.Real } mark)
            {
                // (A cell saying no thing at all - no id, or none the game's numbers read: the game's own looking
                // for a free cell counts any mark that isn't the empty's -4 as a thing's (scr_inventory_cells_get_items
                // reads the id and asks nothing of the thing behind it), so a cell left saying no number takes no
                // put, move or take-away either, empty on the screen. The empty is the -4 every untelling leaves;
                // said so here, whatever way the saying went.)
                cell["itemID"] = -4;
                unmarked++;
                continue;
            }
            int column = cell.Get("column").AsInt, row = cell.Get("row").AsInt;
            double? covering = null;
            foreach (var (id, atColumn, atRow, wide, tall) in standing)
            {
                if (column < atColumn || column >= atColumn + wide || row < atRow || row >= atRow + tall)
                    continue;
                if (id == mark.AsReal)
                {
                    covering = id;
                    break;                              // (the thing it already says stands here: kept)
                }
                covering ??= id;
            }
            if (covering is { } over)
            {
                if (mark.AsReal != over)
                {
                    cell["itemID"] = over;
                    repaired++;
                }
            }
            else if (mark.AsReal != -4)
            {
                // (A cell saying a thing that doesn't stand here: the thing it says may yet stand - an item of no
                // owner of ours laid in the grid by a handoff that never came of it, a thing made and never told,
                // a copy a race's word left behind ("it has already moved on"): such a thing's own telling re-marks
                // its cells whatever this freeing says, and the ghost stands for good, the freeing never lasting -
                // the mark's thing gone, the freeing is the last of it; the mark's thing standing and no one's of
                // ours, the two say against each other every breath. The thing is asked for and taken off with its
                // claims here - an item of no owner of ours has no standing in our grid, and its own game has its
                // copy. What's gone needs no taking off: the cell is simply given up.)
                Instance claim = Instance.Of(mark);
                Instance holder = Instance.Of(claim.Get("owner"));
                if (!claim.IsNone && !claim.IsGone && !holder.IsNone && !holder.Equals(owner))
                {
                    _context.Log($"Containers here: {new InventoryItem(claim).Name} stood in our pockets owned by no one of ours - taken off with its claims");
                    ItemDestroy(claim);
                    purged++;
                }
                cell["itemID"] = -4;
                repaired++;
            }
        }
        if (repaired > 0 || misplaced > 0)
        {
            string said = purged > 0 ? $"; {purged} thing(s) of no owner of ours stood in the grid, taken off with their claims" : "";
            said += unmarked > 0 ? $"; {unmarked} cell(s) said no thing at all, made to say the empty" : "";
            said += misplaced > 0 ? $"; {misplaced} thing(s) stood told in their cells yet drawn away from them, made to stand on them" : "";
            _context.Log($"Containers here: {repaired} pockets cell(s) read as gone or empty under what stands there, put right{said}");
        }
    }

    // The pockets' grid put right at the moment it's opened (the open hook's after): whatever the last sweep
    // left reading as a gone thing - a ghost cell, occupied by nothing, taking a put, a move or a take away -
    // goes at once, not at the sweep's next throttled look. The same saying over as RepairPockets does, forced
    // past the throttle: what stands in the grid says what its cells read.
    private void PocketsOpened()
    {
        if (!Gm.InGame || Rooms.IsChanging)
            return;
        RepairPockets(true);
    }

    // Whether a thing standing in the grid can't be seen: made and never told - its empty still true, or its
    // drawing never set (the game's Draw shows a thing only while !empty && is_drawning). Every making and
    // placing tells a thing as it goes (event_user(1) and (2), as scr_inventory_add, the loader's and the
    // add-item's scripts all run), so an untold thing in the grid is no item of it: unseen, its cells read as
    // occupied by a thing the eye can't find - the ghost. A word a thing's kind keeps not reads as told: no
    // ghost of it here.
    private static bool Unseen(Instance slot)
    {
        GmValue empty = slot.Get("empty"), drawing = slot.Get("is_drawning");
        return (!empty.IsUndefined && empty.AsBool) || (!drawing.IsUndefined && !drawing.AsBool);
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
        ClearItemCells(slot);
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

    // An item slot taken away as the game does (its own leaving first - taken off, if it was on). Its cells
    // are given up first (ClearItemCells): a thing of more cells than one that goes without its covered cells
    // told empty leaves them occupied by a thing that isn't there - cells nothing can be put in, moved or
    // taken away, showing empty.
    private static void ItemDestroy(Instance slot)
    {
        if (!slot.IsNone && slot.Exists)
        {
            ClearItemCells(slot);
            Game.CallScript("scr_item_destroy", default, slot, true);
        }
    }

    // An item's cells given up, every one of them: the game's own telling (scr_item_cells_update) untells the
    // rectangle its sprite now measures (cells_x by cells_y from its anchor) - then any cell of its container
    // still reading as this item is untold too (GiveUpCells), whatever size it was told at when it was laid
    // there (a stack re-sprited since, a sprite sized for the hand it was worn in, a look that settled after it
    // was put in): a cell left reading as a gone thing is a ghost cell, occupied by nothing. An item in no cell
    // (worn, dragged, being made) stands in no cells. (The game's own untellings ride the same sweep:
    // CellsUntold.)
    private static void ClearItemCells(Instance slot)
    {
        if (slot.IsNone || !slot.Exists)
            return;
        Game.CallScript("scr_item_cells_update", default, slot, false);
        GiveUpCells(slot);
    }

    // The game's untelling of a thing's cells (scr_item_cells_update's second word false) run: what it leaves
    // reading as the thing - a cell of its container told of it at a measure it no longer stands at - is given
    // up too (GiveUpCells). A telling (true) marks only the cells standing empty and is left as the game tells
    // it.
    private static void CellsUntold(ScriptCall call)
    {
        if (call.Args.Length < 2 || call.Args[1].AsBool)
            return;
        Instance slot = Instance.Of(call.Args[0]);
        if (slot.IsNone || !slot.Exists)
            return;
        GiveUpCells(slot);
    }

    // Every cell of an item's container still reading as it, untold - whatever size it was told at when the item
    // was laid there. Never calls the game's own untelling (its hook would come round again): the caller untells
    // first. An item in no cell (worn, dragged, being made) stands in no cells.
    private static void GiveUpCells(Instance slot)
    {
        if (slot.IsNone || !slot.Exists)
            return;
        Instance cell = Instance.Of(slot.Get("guiParent"));
        Instance container = cell.IsNone ? default : Instance.Of(cell.Get("guiParent"));
        if (container.IsNone || slot.Get("id") is not { Kind: GmKind.Real } own
            || DsList.From(container.Get("guiChildrenList")) is not { } cells)
            return;
        for (int i = 0; i < cells.Count; i++)
        {
            GmValue found = cells[i];
            if (found.Kind != GmKind.Real || found.AsReal < 0)
                continue;
            Instance covered = Instance.Of(found);
            if (!covered.IsNone && covered.Exists && covered.Get("itemID") is { Kind: GmKind.Real } mark
                && mark.AsReal == own.AsReal)
                covered["itemID"] = -4;
        }
    }

    // A thing put on a cell by the game's own attaching (scr_item_attach_to_cell - the drop, the swap's handoff, the
    // loader's, scr_inventory_add's) run: made to stand on its cell and be seen standing there (SetStanding), the
    // saying scr_inventory_add gives before it attaches, given here for every attach alike. What stands in a cell is
    // drawn on it: no cell reads as a thing's while the thing is drawn away from it, out of sight - the ghost.
    private static void AttachedToCell(ScriptCall call)
    {
        if (call.Args.Length < 2)
            return;
        Instance slot = Instance.Of(call.Args[0]);
        Instance cell = Instance.Of(call.Args[1]);
        if (slot.IsNone || !slot.Exists || cell.IsNone || !cell.Exists)
            return;
        SetStanding(slot, cell);
    }

    // A thing made to stand on its cell and be seen standing there, as scr_inventory_add makes a thing it places:
    // said seen (scr_guiVisibleUpdate's true - a thing's guiVisibility is true from its making, so this only says
    // what the thing's own breath left unseen), its offsets from the cell given up (an equipment slot's centring, a
    // window's place - whatever it carried from where it was last laid: scr_guiLayoutOffsetUpdate's and
    // scr_guiPositionOffsetUpdate's zeroes), put in its cell's list of children (the game's own adding - a no-op
    // where it's already there, a mending of the chain where it isn't: a thing out of its cell's list is out of the
    // laying's and the seeing's reach), and the cell's laying run again so the thing is on its cell this breath, not
    // at the next update's (the game's own attaching ran its laying before the offsets were given up here). A thing
    // already seen and on its cell is left as it is - every saying here is a no-op then (the offsets are given up,
    // the thing is in its list, the laying says the same place again).
    private static void SetStanding(Instance slot, Instance anchor)
    {
        if (slot.IsNone || !slot.Exists)
            return;
        Game.CallScript("scr_guiVisibleUpdate", default, slot, true);
        Game.CallScript("scr_guiLayoutOffsetUpdate", default, slot, 0, 0);
        Game.CallScript("scr_guiPositionOffsetUpdate", default, slot, 0, 0);
        // (The laying's sayings are a container's: a thing whose parent is no container of the grid's making is
        // left to the sweep's own saying over, not laid on a place that isn't one.)
        if (anchor.IsNone || !anchor.Exists || anchor.Get("guiType").AsInt != 0)
            return;
        Game.CallScript("scr_guiContainerChildAdd", default, anchor, slot);
        Game.CallScript("scr_guiContainerRebuild", default, anchor);
        Game.CallScript("scr_guiContainerUpdate", default, anchor);
    }

    // Whether a thing standing in a cell is drawn on it: at its place - the cell's place and its own offsets from
    // it (a thing in a cell is on the cell; an offset away from it is the ghost's) - and, where the seeing is wanted
    // (the pockets open and seen: a thing of the grid is seen then), seen. The place is said within two pixels: the
    // game's laying rounds a thing's place to its precision's step, and a thing told at its cell stands within a
    // breath of it; an offset worth mending (an equipment slot's centring, a window's place) is away beyond that.
    // A thing with no place to be drawn on - no anchor, or none the game made - is left as the sweep's own criteria
    // rule it, not said of here.
    private static bool DrawnOnCell(Instance slot, Instance anchor, bool seenWanted)
    {
        if (slot.IsNone || !slot.Exists || anchor.IsNone || !anchor.Exists)
            return true;
        double placeX = anchor.Get("x").AsReal + anchor.Get("guiChildrenOffsetLeft").AsReal;
        double placeY = anchor.Get("y").AsReal + anchor.Get("guiChildrenOffsetTop").AsReal;
        if (Math.Abs(slot.Get("x").AsReal - placeX) > 2 || Math.Abs(slot.Get("y").AsReal - placeY) > 2)
            return false;
        return !seenWanted || (slot.Get("visible").AsBool && slot.Get("guiVisible").AsBool);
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

    // Strict: a cell said taken and put back is a change even where the put reads as what stands there already -
    // for a sender whose window may be stale (a fire's cooking window, whose cook of a stack takes one where another
    // game's cook of it already did): the stack moves by as much as they say it moved, never agreed away.
    public static Result Apply(IEnumerable<JsonArray> held, JsonArray ops, bool strict = false)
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
            // (Strict: what they said they took of this cell is a change to settle below, not agreement - the put
            // reading as what stands here is the second game's window not yet knowing of the first's change.)
            if (strict && left.ContainsKey(cell))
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