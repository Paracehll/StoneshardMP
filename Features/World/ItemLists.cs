using System.Collections.Generic;
using System.Linq;
using System.Text.Encodings.Web;
using System.Text.Json;
using System.Text.Json.Nodes;
using StoneForge;

// A container's items loaded into its window (the patcher makes it hookable).
[assembly: HookScript(nameof(Scripts.scr_loadContainerContent))]
// A caravan camp's containers as they're built and as the camp is saved (the patcher makes them hookable).
[assembly: HookScript(nameof(Scripts.scr_locationRoomEntityContainersSaveDataSet))]
[assembly: HookScript(nameof(Scripts.scr_caravanRoomEntitySaveDataGet))]
[assembly: HookScript(nameof(Scripts.scr_caravanRoomEntitySaveDataSet))]

namespace StoneshardMP.Features.World;

// The items a saved container holds, made fit to go to another game and back.
// The game saves a container's items (its loot_list - a fire's cooking pot too)
// by copying the list of them, and each item is a list of its own held there by its number (not nested:
// scr_save_item_single's list, never destroyed). In one game those numbers are its live item lists; written to JSON they
// stay numbers - in another game, nothing, or some other list. A location's state or a corpse sent as it was put
// numbers into the other game that its cooking window then read as items: "object_get_name argument 1 incorrect type
// (undefined)" opening the pot of a fire another player had used, and the game crashed.
// - Portable (to send): each number becomes that item's own list, as JSON - one gone already is left out.
// - Local (as it comes): each item made again as a list of this game's, on its own as the game's own are, and its
//   number put in its place. A bare number (another game's) is never one of ours: left out.
// - And as a container's items are loaded into its window (scr_loadContainerContent), any that isn't an item of this
//   game's is taken out first: what was saved with another game's numbers before this - a host's world keeps the
//   places others last had - loses those, rather than the game crashing on them.
// - And a list of them taken into ours to keep (a caravan state's, merged into the live caravanDataMap) is taken so
//   the item lists are ours - nested, owned - not held by their numbers: the game writes its save as json_encode,
//   which writes what a list owns nested in it and numbers as numbers, so held by numbers alone a save keeps the
//   numbers, and loaded again they're nothing (Take).
// - And a caravan camp's as it's built and saved: the game keeps a camp's saved items by their numbers, shared -
//   a container built of the state's list is a clone of it, the numbers the same (ds_list_clone keeps the values,
//   not the marks), and the game's own saving destroys what the state owns while the containers built of it (and
//   the next save's copy) still go by those numbers - the next camp built then reads numbers of lists gone, and the
//   game crashes where it reads them as the camp rises ("Data structure with index does not exist", the coop's
//   eggs among them). So what isn't one of this game's items is taken out as the camp is built and as the fire's
//   items are poured into the pot, and in the camp each container and the state are given item lists of their own
//   (deep copies, the state's marked so the save keeps them whole): nothing is destroyed while a number still
//   points at it (GuardCamp).
internal static class ItemLists
{
    // Corpse loot_list_meat / loot_list_add are NOT inventory items: they hold
    // alternating object-name/count or object-name/chance values. Converting a
    // chance into a local ds_list ID corrupts butchering (and can alias a live list).
    private static readonly string[] Keys = { "loot_list" };

    // (JSON as the game's json_decode reads it: its text as it is. .NET's own escapes what matters in HTML - ' < > & + -
    // as backslash-u codes, and the game gives up on some: a place's entities written so didn't load, and the game
    // crashed entering it - "Data structure with index does not exist" in o_roomEntityLoader.)
    private static readonly JsonSerializerOptions ForGame = new() { Encoder = JavaScriptEncoder.UnsafeRelaxedJsonEscaping };

    /// <summary>Hooks the game's loading of a container's items, to take out any that isn't one of ours - and a campfire's
    /// look at its items (its alarm 3: a pot among them?), which reads each one before any window loads them (#82).</summary>
    public static void GuardLoading(ModContext context)
    {
        Scripts.scr_loadContainerContent.Before(context, call =>
        {
            if (call.Args.Length > 0)
                CleanList(call.Args[0]);
            return false;
        });
        context.OnCode("gml_Object_o_campfire01_Alarm_3", before: (fire, _) =>
        {
            if (!fire.IsNone && fire.Exists)
                CleanList(fire.Get("loot_list"));
            return false;
        });
    }

    /// <summary>Guards a caravan camp's item lists as the camp is built and saved: the game keeps a camp's saved
    /// items by numbers shared between the state (global.caravanRoomMap) and the containers built of it (its own
    /// clone shares them), and our sync makes those numbers' lists the state's own - owned, destroyed when the
    /// state is taken afresh (ItemLists.Take) or the game saves the camp (every room change saves it, and what the
    /// state owned is destroyed with its old entry) - while the containers built of them (and the next save's
    /// copy) still go by those numbers: the next camp built reads numbers of lists gone, and the game crashes
    /// where it reads them as the camp rises. So what isn't one of this game's items is taken out as it's read,
    /// and in the camp each container and the state are given item lists of their own (deep copies): nothing is
    /// destroyed while a number still points at it.</summary>
    public static void GuardCamp(ModContext context)
    {
        // (The camp's containers as they're built - scr_locationRoomEntityContainersSaveDataSet lays a container's
        // saved items into it (a clone of the state's list, the numbers shared with it), and the game reads every
        // one as the camp rises (the coop's eggs: scr_container_add_new_item): what's gone is taken out, and in
        // the camp the container is given lists of its own - the state's and the container's sharing no number,
        // however either is destroyed after.)
        Scripts.scr_locationRoomEntityContainersSaveDataSet.After(context, call =>
        {
            if (call.Args.Length < 1 || Instance.Of(call.Args[0]) is not { Exists: true } container
                || DsList.From(container.Get("loot_list")) is not { Exists: true } items)
                return;
            CleanItems(items);
            if (Camp())
                OwnItems(items);
        });
        // (The state's read as the camp is built from it (scr_caravanRoomEntitySaveDataGet): the fire's items
        // poured into the pot on arrival are read off the state's list directly (the game's own scr_loot_drop_
        // saved reads every number), so the numbers gone are taken out there too.)
        Scripts.scr_caravanRoomEntitySaveDataGet.After(context, call =>
        {
            if (DsMap.From(call.Result) is { Exists: true } map && map.GetList("loot_list") is { } items)
                CleanItems(items);
        });
        // (The state's written as the camp is left (scr_caravanRoomEntitySaveDataSet): the container's items made
        // the state's own - deep copies, marked - so what the save is written of keeps them (the game writes its
        // save as json_encode, which writes what a list owns nested in it), and the container's own lists (the
        // game marks what it adds to a container, and destroys them with it) are not what the state holds: the
        // container dying with the camp leaves the state's good, and the next camp built of them has its items.)
        Scripts.scr_caravanRoomEntitySaveDataSet.Before(context, call =>
        {
            if (call.Args.Length >= 2 && DsMap.From(call.Args[1]) is { Exists: true } map)
            {
                if (map.GetList("loot_list") is { } items)
                {
                    CleanItems(items);
                    OwnItems(items);
                }
                // (The coop keeps its container's items one map down.)
                if (map.GetMap("containerDataMap") is { } coop && coop.GetList("loot_list") is { } coopItems)
                {
                    CleanItems(coopItems);
                    OwnItems(coopItems);
                }
            }
            return false;
        });
    }

    // Every item in a live list of items made a list of this list's own (a deep copy, marked in it): what reads
    // the list and what it was copied from share no number, so however one is destroyed - a container with the
    // camp it stood in, the state with the entry it was saved in - the other's stay good.
    private static void OwnItems(DsList items)
    {
        for (int i = 0; i < items.Count; i++)
        {
            if (DsList.From(items[i]) is not { Exists: true } source)
                continue;
            var made = DsList.Create();
            made.AssignFrom(source);
            items[i] = made.Id;
            Game.CallBuiltin("ds_list_mark_as_list", items.Id, i);
        }
    }

    // Whether a caravan camp stands in our game (its loader or saver with it): the copies are made for the camp's
    // containers alone - a dungeon's, a house's keep sharing what the game's own saves hold, as they do.
    private static int _campLoader = -2, _campSaver = -2;
    private static bool Camp()
    {
        if (_campLoader == -2)
            _campLoader = Gm.AssetGetIndex("o_caravanLoader");
        if (_campSaver == -2)
            _campSaver = Gm.AssetGetIndex("o_caravanSaver");
        return (_campLoader >= 0 && Game.CallBuiltin("instance_number", _campLoader).AsInt > 0)
            || (_campSaver >= 0 && Game.CallBuiltin("instance_number", _campSaver).AsInt > 0);
    }

    /// <summary>A container's or corpse's live list of items (its loot_list...) with what isn't one of this game's items
    /// taken out; how many were.</summary>
    public static int CleanList(GmValue list)
        => DsList.From(list) is { Exists: true } items ? CleanItems(items) : 0;

    // What isn't an item of this game's taken out of a live list of items; how many were. A number whose list is
    // gone (destroyed with what owned it, or another game's) is: the game reads every one as it lays items back
    // (scr_inv_container_add reads an item list's third element - which container's, which cell - as a camp rises,
    // the coop's eggs among the reads), and a number gone there crashes the game ("Data structure with index does
    // not exist").
    private static int CleanItems(DsList items)
    {
        int removed = 0;
        for (int i = items.Count - 1; i >= 0; i--)
            if (!IsItem(items[i]))
            {
                items.RemoveAt(i);
                removed++;
            }
        return removed;
    }

    /// <summary>A saved state's JSON (a location's entities, a corpse) with the numbers in its item lists that aren't one
    /// of this game's items taken out; how many were (0: the JSON as it was).</summary>
    public static (string Json, int Removed) Clean(string json)
    {
        if (!Keys.Any(key => json.Contains('"' + key + '"')) || JsonNode.Parse(json) is not { } root)
            return (json, 0);
        int removed = Clean(root);
        return removed > 0 ? (root.ToJsonString(ForGame), removed) : (json, 0);
    }

    /// <summary>Saved JSON the game may not read - written by .NET's escaping (backslash-u codes) - written again as the
    /// game reads it; whether it changed. (What 0.4.1 to 0.4.4 wrote into some places' saved state, and their saves.)</summary>
    public static (string Json, bool Changed) Readable(string json)
    {
        if (!json.Contains(@"\u") || JsonNode.Parse(json) is not { } root)
            return (json, false);
        string written = root.ToJsonString(ForGame);
        return (written, written != json);
    }

    private static int Clean(JsonNode? node)
    {
        int removed = 0;
        if (node is JsonObject map)
        {
            foreach (var (key, value) in map.ToList())
            {
                if (Keys.Contains(key) && value is JsonArray items)
                {
                    for (int i = items.Count - 1; i >= 0; i--)
                        if (items[i] is JsonValue number && number.TryGetValue(out double id) && !IsItem(id))
                        {
                            items.RemoveAt(i);
                            removed++;
                        }
                }
                else
                    removed += Clean(value);
            }
        }
        else if (node is JsonArray array)
            foreach (JsonNode? item in array)
                removed += Clean(item);
        return removed;
    }

    // (An item as the game keeps one: a list of its own, first its object's or weapon's name - or its object's number,
    // which the loader takes too.)
    private static bool IsItem(DsList item)
    {
        // scr_inv_container_add reads an item's name (0), which container's (2) and which cell's (3) as a camp
        // rises, and does the cell's arithmetic with them - a number gone stale, landing on a list too short to
        // hold them or holding something else there, faults the game on the cell's modulo ("undefined value" in
        // scr_inv_container_add, a caravan coop's eggs among the reads). So an item runs to at least those four,
        // the container's and the cell's real numbers as the game reads them.
        if (item.Count < 4)
            return false;
        GmValue what = item[0];
        if (!(what.Kind == GmKind.String
            || what.Kind == GmKind.Real && what.AsReal >= 0 && Game.CallBuiltin("object_exists", what).AsBool))
            return false;
        GmValue container = item[2], cell = item[3];
        return container.Kind == GmKind.Real && cell.Kind == GmKind.Real;
    }

    private static bool IsItem(GmValue entry)
        => DsList.From(entry) is { Exists: true } item && IsItem(item);

    /// <summary>Whether a key of a saved state holds a container's items (a loot_list, by name - Keys).</summary>
    public static bool IsLootList(GmValue key)
        => key.Kind == GmKind.String && Keys.Contains(key.AsString);

    /// <summary>A container's loot_list taken into ours to keep, as a caravan state's comes (see <see cref="Local"/>):
    /// each entry the number of a list of this game's, made as the other game's word came in. The entries' item lists
    /// are nested in ours - owned, in the given order, in place of what ours held - and any that isn't an item of this
    /// game's left out. Ours must own them, not hold them by their numbers: the game writes its save as json_encode,
    /// and only what a list owns nested in it goes into the save as the items they are - held by numbers alone, a save
    /// keeps the numbers, and loaded again they're nothing: the caravan campfire's pot, its food and its spoilage gone
    /// across a save. (The game's own scr_save_item marks its item lists so; a loot_list taken in from another game's
    /// word is ours to mark. Where the given entries are the lists themselves - our own word come back, kept where it
    /// matched ours - they're copied into ours in place instead, ours' own kept as they are: DsList.AssignFrom.)</summary>
    public static void Take(DsList mine, DsList given)
    {
        // (Its entries the item lists themselves: copied into ours in place - ours' own kept, the marking with them.)
        if (given.Count > 0 && given.IsList(0))
        {
            mine.AssignFrom(given);
            return;
        }
        var items = new List<DsList>();
        for (int i = 0; i < given.Count; i++)
            if (DsList.From(given[i]) is { Exists: true } item && IsItem(item))
                items.Add(item);
        mine.Clear();
        foreach (DsList item in items)
            mine.AddList(item);
    }

    public static string Portable(string json) => Walk(json, portable: true);

    public static string Local(string json) => Walk(json, portable: false);

    private static string Walk(string json, bool portable)
    {
        if (!Keys.Any(key => json.Contains('"' + key + '"')) || JsonNode.Parse(json) is not { } root)
            return json;
        Visit(root, portable);
        return root.ToJsonString(ForGame);
    }

    private static void Visit(JsonNode? node, bool portable)
    {
        if (node is JsonObject map)
        {
            foreach (var (key, value) in map.ToList())
            {
                if (Keys.Contains(key) && value is JsonArray items)
                    map[key] = portable ? ToPortable(items) : ToLocal(items);
                else
                    Visit(value, portable);
            }
        }
        else if (node is JsonArray array)
            foreach (JsonNode? item in array)
                Visit(item, portable);
    }

    /// <summary>A state another game sent in portable form (<see cref="Portable"/>), made ready to take into ours, which
    /// we have as <paramref name="mine"/> (our own JSON of it, numbers and all): each container's items made again as
    /// lists of this game's - unless they're the same items it already has where we have it, whose own lists are kept
    /// (taken again and again, a caravan's camp would make every container's items anew each time, never freed). And
    /// what's null in it left out: the game reads JSON's null as a pointer, which can't be put in a map of ours - a unit's
    /// saved callerId (undefined, written as null) stopped every caravan update at each unit in its camp (#73).</summary>
    public static string LocalAgainst(string json, string mine)
    {
        if (JsonNode.Parse(json) is not { } root)
            return json;
        JsonNode? ours = null;
        try { ours = JsonNode.Parse(mine); }
        catch (JsonException) { }
        VisitAgainst(root, ours);
        return root.ToJsonString(ForGame);
    }

    private static void VisitAgainst(JsonNode? node, JsonNode? ours)
    {
        if (node is JsonObject map)
        {
            foreach (var (key, value) in map.ToList())
            {
                JsonNode? mine = ours is JsonObject o && o.TryGetPropertyValue(key, out var m) ? m : null;
                if (value is null)
                    map.Remove(key);
                else if (Keys.Contains(key) && value is JsonArray items)
                    map[key] = mine is JsonArray ids && JsonNode.DeepEquals(ToPortable(ids), items) ? ids.DeepClone() : ToLocal(items);
                else
                    VisitAgainst(value, mine);
            }
        }
        else if (node is JsonArray array)
            for (int i = 0; i < array.Count; i++)
                VisitAgainst(array[i], ours is JsonArray a && i < a.Count ? a[i] : null);
    }

    private static JsonArray ToPortable(JsonArray ids)
    {
        var items = new JsonArray();
        foreach (JsonNode? entry in ids)
        {
            JsonNode? item = null;
            if (entry is JsonArray already)
                item = already.DeepClone();
            else if (entry is JsonValue number && number.TryGetValue(out double id)
                && DsList.From(id) is { Exists: true } live)
                item = live.ToJsonNode();
            if (item != null)
                items.Add(NoNulls(item));
        }
        return items;
    }

    // An item's JSON with the null members of its maps taken out: the game reads JSON's null as a pointer, which can't
    // be put in a map of ours (a unit's saved callerId, undefined written as null, stopped every caravan update at each
    // unit in its camp, #73; and a value the game has no JSON for - a NaN, an undefined - is written as null). A list's
    // elements stay where they are: an item's list is positional, and taking one out would shift the rest.
    private static JsonNode NoNulls(JsonNode node)
    {
        if (node is JsonObject map)
        {
            foreach (var (key, value) in map.ToList())
                if (value is null)
                    map.Remove(key);
                else
                    NoNulls(value);
        }
        else if (node is JsonArray array)
        {
            foreach (JsonNode? element in array)
                if (element is not null)
                    NoNulls(element);
        }
        return node;
    }

    private static JsonArray ToLocal(JsonArray items)
    {
        var ids = new JsonArray();
        foreach (JsonNode? entry in items)
            if (entry is JsonArray item && DsList.FromJson(item.ToJsonString()) is { } made)
                ids.Add(made.Id);
        return ids;
    }
}
