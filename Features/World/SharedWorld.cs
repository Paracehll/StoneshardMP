using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text.Json.Nodes;
using StoneForge;

namespace StoneshardMP.Features.World;

// The game side of the shared world (WorldSync): world-map tiles - their areas' seeds and their dungeons - locations'
// saved state, and the weather. (Legacy: scr_mp_tile_*, scr_mp_dungeon_*, scr_mp_location_*, scr_mp_weather_*.)
internal static class SharedWorld
{
    // (Where the world's words are logged - the world sync's context, given as it's made.)
    internal static ModContext? Logger;

    // (Applying another game's shared news - a tile, a shared call - nests: a depth, not a flag. While it's up,
    // everything that shares writes holds them back: the news was written here by the same call the others make,
    // and sent back it would be applied there, written, sent here - around forever. WorldSync's tile apply and
    // QuestSync's shared calls raise it; every hook that shares a write reads it.)
    private static int _applyingDepth;
    internal static bool ApplyingNews => _applyingDepth > 0;
    internal static void BeginApplying() => _applyingDepth++;
    internal static void EndApplying() => _applyingDepth--;

    // Floors the game rejected and is building again: (cell, floor, day) -> attempts.
    private static readonly Dictionary<string, int> DungeonRetries = new();

    /// <summary>The seed our world map is made from (every location, village and dungeon); -1 with none.</summary>
    public static double WorldSeed() => Game.Global["seed"] is { Kind: GmKind.Real } seed ? seed.AsReal : -1;

    // (The day of the calendar, from 1: what a respawn and a dungeon reset mix into their seeds.)
    private static double Day => Math.Floor(Time.Timestamp / (double)GameTime.MinutesPerDay) + 1;

    // ---- seeds ----

    /// <summary>In place of scr_globaltile_seed_validate: the game's own version, except that a world-map tile's
    /// layout seeds (first visit, or a respawn) come from the world seed instead of randomize() - so every game in the
    /// same world builds the same area there. The tile, when one of its seeds was set (to tell the others); null if not.</summary>
    public static WorldTile? TileSeedValidate(GmValue key, GmValue tileX, GmValue tileY)
    {
        if (WorldMap.PlayerCell is not { } here)
            return null;
        var tile = new WorldTile(tileX.IsUndefined ? here.X : tileX.AsInt, tileY.IsUndefined ? here.Y : tileY.AsInt);
        string name = key.AsString;
        GmValue Generated() => tile.Get(name, TileLayer.Generated) is { IsUndefined: false } value ? value : -1;
        switch (name)
        {
            case "seed":
            case "growSeed":
            case "mobsSeed":
            case "presetSeed":
            {
                double seed = tile.Seeds[name];
                string location = Locations.TagAt(tile.X, tile.Y);
                if (Locations.Exists(location) && seed == -1)
                {
                    tile[name] = Generated();
                    return tile;
                }
                if (seed == -1 || seed == -2)
                {
                    tile[name] = TileSeed(name, tile, seed == -2);
                    return tile;
                }
                break;
            }
            case "containersSeed":
            case "Trade_Seed":
                if (tile.Seeds[name] == -1)
                {
                    tile[name] = Generated();
                    return tile;
                }
                break;
        }
        return null;
    }

    // A tile's layout seed from the world seed: the same in every game in this world. A respawn mixes in the in-game
    // day (the host keeps everyone's clock), so it gets a new layout - the same in every game that respawns it that
    // day.
    private static double TileSeed(string key, WorldTile tile, bool respawn)
    {
        int kind = key switch { "growSeed" => 2, "mobsSeed" => 3, "presetSeed" => 4, _ => 1 };
        double salt = respawn ? Day : 0;
        double mix = WorldSeed() + tile.X * 73856093.0 + tile.Y * 19349663.0 + kind * 83492791.0 + salt * 2654435761;
        return Game.WithSeed((long)(Math.Abs(mix) % 2147483647), () => (double)Gm.IrandomRange(1, 2000000000));
    }

    /// <summary>A seed for the dungeon at the player's world-map cell - kind 1: the layout of a floor, 2: which floors
    /// are special - from the world seed, so every game in this world builds the same dungeon. Mixed with the in-game day
    /// (a dungeon that resets gets a new layout, the same everywhere that day) and, for a floor the game rejected and is
    /// building again (DungeonRetry), the attempt. -1: a prologue dungeon (as vanilla).</summary>
    public static long DungeonSeed(int kind, int floor)
    {
        if (WorldMap.PlayerCell is not var (x, y))
            return -1;
        int retry = kind == 1 && DungeonRetries.TryGetValue(RetryKey(floor), out int n) ? n : 0;
        double mix = WorldSeed() + x * 73856093.0 + y * 19349663.0 + (10 + kind) * 83492791.0 + floor * 50331653.0
            + Day * 2654435761 + retry * 40503.0;
        return (long)(Math.Abs(mix) % 2147483647);
    }

    /// <summary>The floor just built was rejected (o_dungeon_controller's user event 5): the game drops its seed and
    /// restarts the room for a new one. Ours comes from the world seed, so the attempt is counted - the next seed mixes
    /// it in - or the same floor is built, rejected and restarted forever. Every game rejects the same layout, so they
    /// count alike and still build the same floor.</summary>
    public static void DungeonRetry()
    {
        string key = RetryKey(WorldMap.DungeonFloor);
        DungeonRetries[key] = DungeonRetries.GetValueOrDefault(key) + 1;
    }

    // Which floor build a retry count belongs to: the world-map cell, the floor and the in-game day.
    private static string RetryKey(int floor) => (WorldMap.PlayerCell is var (x, y) ? $"{x}_{y}" : "none") + $"_{floor}_{Day}";

    // ---- locations ----

    /// <summary>A location's saved state as the game keeps it - its tags, preset flags and entities (what's dead, taken,
    /// opened) - as JSON for the others (LocationStore). "" if there's none.</summary>
    public static string LocationExport(string location, GmValue room, GmValue preset)
        => Locations.Get(location)?.Room(room)?.Preset(preset)?.Export() is { EntitiesJson: not null } state ? Portable(state).ToJson() : "";

    /// <summary>A location's state with its containers' and corpses' items as items, fit for another game (ItemLists).</summary>
    public static LocationState Portable(LocationState state)
        => state.EntitiesJson is { } json ? state with { EntitiesJson = ItemLists.Portable(json) } : state;

    /// <summary>Another game's saved state for a location (LocationExport) into our world data, where the game keeps its
    /// own save of that location, so our next visit there loads theirs. The flags go too: they decide whether its
    /// spawners run on entry, so a location we never visited doesn't spawn fresh mobs on top of theirs. What happened,
    /// for the log ("" for nothing to say).</summary>
    public static string LocationStore(string json)
    {
        if (!Gm.InstanceExists(GameObjectId.o_player) || !Locations.Available)
            return "";
        if (LocationState.FromJson(json) is not { } state)
            return "unreadable location";
        string what = $"{state.Location} / {state.Room} / {state.Preset}";
        // We're standing in it: our live copy is the current one. (A dungeon floor's refusal said of - the
        // state that arrives for a floor we're still in is dropped here, and a floor that comes back wrong
        // is a question of states like this one.)
        if (Locations.Here is var (location, room) && location == state.Location && room.AsString == state.Room.AsString)
            return state.Room.AsString.StartsWith("r_dungeon", StringComparison.Ordinal)
                ? $"location {what}: we're still in it - ours kept, theirs dropped"
                : "";
        // (Its containers' and corpses' items kept as items, never as this game's numbers for them: ItemLists.) The state
        // is kept as the JSON text the game decodes when the room loads - and the game's decoder makes each item array a
        // list of its own, marked, while a bare number stays a number. Ours would mean nothing there: another game's
        // numbers, or our own gone with the room that held them, and the campfire's pot (its loot_list) is loaded as
        // what it saved - its items checked and the dead numbers taken out, the wild campfire's contents disappearing
        // across leaving the place and coming back. Portable keeps them as items (and takes in an older state still
        // held by numbers: what's alive here made an item, what's dead left out).
        if (state.EntitiesJson is { } entities)
            state = state with { EntitiesJson = ItemLists.Portable(entities) };
        return Locations.Store(state) ? $"location {what}: stored" : $"location {what}: its state didn't read back - kept ours";
    }

    // ---- tiles ----

    // Whether a number names a data structure alive in this game: the tile data's structure-valued keys (the enter
    // markers' list, the game keeps one per location) hold such ids, and they're this game's own - a number means
    // nothing to another game. The types asked in turn: the game's map, list and (this runtime's) the list again.
    internal static bool LiveStructure(GmValue value)
        => value.Kind == GmKind.Real && value.AsReal >= 0
            && (Game.CallBuiltin("ds_exists", value.AsReal, 0).AsBool
                || Game.CallBuiltin("ds_exists", value.AsReal, 1).AsBool
                || Game.CallBuiltin("ds_exists", value.AsReal, 2).AsBool);

    /// <summary>A world-map tile as JSON for the others (TileApply): the seeds its areas are built from (-1: not set
    /// here), its dungeon, if it has one - every value: numbers and text as they are, its maps (the saved floor
    /// graphs, which rooms dropped what, the boss's name) as {m: their JSON}, its lists as {l: their JSON}. (Its
    /// contract_map is an index into the handed-out contracts, the same in every game: ContractSync.) And the tile's
    /// own data keys the game keeps saved on it - the location's name and kind, its fraction, a room's rent - the
    /// word of the game that wrote them. "" outside a world.</summary>
    public static string TileExport(WorldTile tile)
    {
        if (!WorldMap.Available || tile.X < 0 || tile.Y < 0 || tile.X >= WorldMap.Width || tile.Y >= WorldMap.Height)
            return "";
        var seeds = new JsonArray(TileSeeds.Names.Select(name => (JsonNode)tile.Seeds[name]).ToArray());
        var data = new JsonObject();
        if (tile.Saved is { } saved)
            foreach (GmValue key in saved.Keys)
            {
                if (key.Kind != GmKind.String || TileSeeds.Names.Contains(key.AsString) || key.AsString == "dungeon")
                    continue;
                GmValue value = saved[key.AsString];
                // (A key the game marked as holding a structure - the enter markers' list, the settlement's npc
                // data - travels as its contents, typed: a bare number naming one of ours would mean nothing to
                // another game, and sent across it pointed their tile at a structure that isn't there. The marks
                // are the game's own word (ds_map_is_list, ds_map_is_map) and the only word taken: everything the
                // game writes by plain scr_globaltile_set is a value - a name, a faction, a room's rent and its
                // days - and goes as it is. An older guess here (a number that merely named one of our live
                // structures) held a room's rent home and the bed it paid for stayed shut to the others.)
                if (saved.GetList(key.AsString) is { } list)
                {
                    data[key.AsString] = new JsonObject { ["l"] = list.ToJson() };
                    continue;
                }
                if (saved.GetMap(key.AsString) is { } map)
                {
                    data[key.AsString] = new JsonObject { ["m"] = map.ToJson() };
                    continue;
                }
                // (A rent that isn't: every tile the game writes carries rentRoomDays = 0 and rentRoomTimestamp = 0,
                // and each said at every tile's word was the log's bulk. A room actually booked is the news.)
                if (key.AsString.StartsWith("rent") && value.Kind == GmKind.Real && value.AsReal != 0)
                    Logger?.Log($"Tile {tile.Tag}: {key.AsString} = {value.AsReal:0} goes to the others");
                if (value.ToJsonNode() is { } scalar)
                    data[key.AsString] = scalar;
            }
        JsonNode dungeon = -1;
        if (tile.Dungeon is { } found)
        {
            var values = new JsonObject();
            foreach (GmValue key in found.Keys)
            {
                if (key.Kind != GmKind.String)
                    continue;
                if (found.GetMap(key.AsString) is { } map)
                    values[key.AsString] = new JsonObject { ["m"] = map.ToJson() };
                else if (found.GetList(key.AsString) is { } list)
                    values[key.AsString] = new JsonObject { ["l"] = list.ToJson() };
                else if (found[key.AsString].ToJsonNode() is { } scalar)
                    values[key.AsString] = scalar;
            }
            dungeon = values;
        }
        return new JsonObject
        {
            ["x"] = tile.X, ["y"] = tile.Y, ["keys"] = new JsonArray(TileSeeds.Names.Select(k => (JsonNode)k).ToArray()),
            ["seeds"] = seeds, ["data"] = data, ["dungeon"] = dungeon,
        }.ToJsonString();
    }

    /// <summary>Another game's world-map tile (TileExport): its seeds (-1: not set there, ours kept) and its dungeon's
    /// values, so the areas and dungeon there are built and behave as theirs - a floor they've built is rebuilt from their
    /// saved graph. And its data keys - the location's name, its fraction, a room's rent - the writer's word, the tile
    /// we're standing on included (a room booked here is this bed's business here). The seeds of the tile we're on are
    /// not taken: its area is built here already. Its dungeon is: taken whole whenever no floor of it is live here (on
    /// the surface, at its door - there it's only read on entry); inside a live floor it's left alone - unless we have
    /// no word of its type yet - but the per-floor seeds we have none of are taken (TakeMissingFloorSeeds).
    /// False: not applied now - no player, or between rooms (no cell) - and the caller tries it again next frame.
    /// A tile word arriving in the moment a room change has no player yet was dropped for good before, and a dungeon
    /// floor seeded from the word it missed (the first player's visits) was built another dungeon's way.</summary>
    public static bool TileApply(string json)
    {
        if (!Gm.InstanceExists(GameObjectId.o_player) || WorldMap.PlayerCell is not { } here)
            return false;
        if (JsonNode.Parse(json) is not JsonObject s || s["seeds"] is not JsonArray seeds || s["keys"] is not JsonArray keys)
            return true;
        var tile = new WorldTile(s["x"]!.GetValue<int>(), s["y"]!.GetValue<int>());
        bool standing = tile == here;
        if (tile.X < 0 || tile.Y < 0 || tile.X >= WorldMap.Width || tile.Y >= WorldMap.Height)
            return true;
        for (int i = 0; i < keys.Count && i < seeds.Count; i++)
            if (!standing && GmValue.FromJsonNode(seeds[i]) is { Kind: GmKind.Real } seed && seed.AsReal != -1)
                tile[keys[i]!.GetValue<string>()] = seed;
        if (s["data"] is JsonObject data)
        {
            // if (data.Any(k => k.Key.StartsWith("rent")))
            //     Logger?.Log($"Tile {tile.Tag}: the room's rent came from the writer - {string.Join(", ", data.Where(k => k.Key.StartsWith("rent")).Select(k => $"{k.Key}={k.Value?.ToJsonString()}"))}");
            foreach (var (key, value) in data.ToList())
            {
                // (A structure travels as its contents and is remade here - the game's own setters store it (a
                // fresh one; the tile's stale one destroyed there), its contents the writer's.)
                if (value is JsonObject { } typed)
                {
                    if (typed["l"] is { } listJson && DsList.FromJson(listJson.GetValue<string>()) is { } made)
                    {
                        Game.CallScript("scr_globaltile_set_list", default, key, made.Id, tile.X, tile.Y);
                        continue;
                    }
                    if (typed["m"] is { } mapJson && DsMap.FromJson(mapJson.GetValue<string>()) is { } madeMap)
                    {
                        Game.CallScript("scr_globaltile_set_map", default, key, madeMap.Id, tile.X, tile.Y);
                        continue;
                    }
                }
                if (value is not (JsonObject or JsonArray) && GmValue.FromJsonNode(value) is { } set)
                    tile[key] = set;
            }
        }
        if (s["dungeon"] is not JsonObject dungeon)
            return true;
        // (The dungeon of the tile we're standing on is taken like any other whenever no floor of it is live here -
        // on the surface, at its door, where the dungeon is only read when it's entered. Standing on its tile is just
        // where we are, not the dungeon built: skipping the copy then kept our own dungeon there (its map came with
        // the world copy), so the floor seeds a visit had written were never taken and entering built another dungeon
        // under the same door - the same entrance, but each of us alone in our own copy of it. Inside a live floor
        // the dungeon is left alone - the floor stands built from it - and only the per-floor seeds we have none of
        // are taken, for the floors below (TakeMissingFloorSeeds) - unless we have no word of its type at all (the
        // copy still in flight as we entered; WorldSync's catacombs fallback): then it's taken whole behind the live
        // floor, so the floors after it are built as the dungeon really is.)
        bool haveDungeon = tile.Dungeon is { } own && own["dungeon_type"].Kind == GmKind.String;
        if (standing && haveDungeon && WorldMap.Floor > 0)
        {
            // The boss's word is taken even here. Killed while we're inside, it is gone from the floor we stand
            // on and every floor after - and its word dropped here is never said again (the writer marks it
            // sent), so leaving and coming back read the old one and set the dungeon modification's curse
            // (Blood Hex, miasma...) anew. Only ever taken to false: a boss can't come back while its floor is
            // live (a dungeon reset, on the surface, says true again with its whole dungeon). The write is the
            // game's own setter under the applying mark - nothing of it goes back out.
            if (dungeon["boss_alive"] is { } aliveWord && GmValue.FromJsonNode(aliveWord) is { } alive && !alive.AsBool)
                tile.SetDungeonValue("boss_alive", false);
            TakeMissingFloorSeeds(tile, dungeon);
            return true;
        }
        string seedsBefore = standing ? DungeonSeedWord(tile) : "";
        // (Through the game's own setters - they make the dungeon if the tile has none yet.)
        foreach (var (key, value) in dungeon.ToList())
        {
            if (value is JsonObject { } nested && nested["m"] is { } m)
            {
                if (DsMap.FromJson(m.GetValue<string>()) is { } map)
                    tile.SetDungeonMap(key, map);
            }
            else if (value is JsonObject { } listed && listed["l"] is { } l)
            {
                if (DsList.FromJson(l.GetValue<string>()) is { } list)
                    tile.SetDungeonList(key, list);
            }
            else
                tile.SetDungeonValue(key, GmValue.FromJsonNode(value));
        }
        if (standing && DungeonSeedWord(tile) is { } now && now != seedsBefore)
            Logger?.Log($"Tile {tile.Tag}: its dungeon taken from the copy (floor {WorldMap.Floor}) - DungeonSeed \"{seedsBefore}\" -> \"{now}\"");
        return true;
    }

    // (A tile dungeon's per-floor seed word ("" with none): what its floors are built from when entered.)
    private static string DungeonSeedWord(WorldTile tile)
        => tile.Dungeon is { } own && own["DungeonSeed"] is { Kind: GmKind.String } seed ? seed.AsString : "";

    // (Inside a live floor of the standing tile's dungeon: its per-floor seeds - the copy's DungeonSeed, "<"-joined,
    // one entry a floor - for the floors we have no seed of ours. A floor we have a seed for keeps ours: it's the
    // floor we're on, or one already built here. The dungeon itself is left alone, the live floor being built from it.)
    private static void TakeMissingFloorSeeds(WorldTile tile, JsonObject dungeon)
    {
        if (GmValue.FromJsonNode(dungeon["DungeonSeed"]) is not { Kind: GmKind.String } theirs)
            return;
        string ours = DungeonSeedWord(tile);
        string merged = MergeFloorSeeds(ours, theirs.AsString);
        if (merged != ours)
        {
            tile.SetDungeonValue("DungeonSeed", merged);
            Logger?.Log($"Tile {tile.Tag}: inside its dungeon (floor {WorldMap.Floor}), the copy's floor seeds we had none of taken - DungeonSeed \"{ours}\" -> \"{merged}\"");
        }
    }

    /// <summary>Two games' per-floor seed words ("<"-joined, one entry a floor) made one: each floor keeps ours where
    /// we have a seed for it (a real number - "" and "-4", the game's cleared seed, are none), and takes theirs where
    /// we have none. Trailing none entries say nothing and are dropped, as the game's own word ends at its last seed.</summary>
    internal static string MergeFloorSeeds(string ours, string theirs)
    {
        string[] own = ours.Split('<');
        string[] other = theirs.Split('<');
        int count = Math.Max(own.Length, other.Length);
        var merged = new string[count];
        for (int i = 0; i < count; i++)
        {
            string keep = i < own.Length ? own[i] : "";
            merged[i] = HasFloorSeed(keep) ? keep : i < other.Length ? other[i] : keep;
        }
        int last = count - 1;
        while (last > 0 && !HasFloorSeed(merged[last]))
            last--;
        return string.Join("<", merged[..(last + 1)]);
    }

    // Whether a floor-seed entry is a seed: a number that isn't "-4" (the game's cleared/none seed).
    private static bool HasFloorSeed(string entry)
        => double.TryParse(entry, NumberStyles.Float, CultureInfo.InvariantCulture, out double seed) && seed != -4;

    // ---- the host's copy for a newcomer ----

    /// <summary>Every location we have a stored state for (its tags), and every world-map tile the save keeps: what a
    /// player coming into our world is copied.</summary>
    public static (List<(string Location, GmValue Room, GmValue Preset)> Locations, List<WorldTile> Tiles) CopyList()
    {
        var locations = new List<(string, GmValue, GmValue)>();
        foreach (string tag in StoneForge.Locations.Tags)
            if (StoneForge.Locations.Get(tag) is { } location)
                foreach (GmValue room in location.Rooms)
                    if (location.Room(room) is { } r)
                        locations.AddRange(r.Presets.Select(preset => (tag, room, preset)));
        var tiles = new List<WorldTile>();
        if (Game.Global["globalmapLocationsDataMap"].AsDsMap is { } map)
            foreach (GmValue tag in map.Keys)
            {
                string text = tag.AsString;
                int sep = text.IndexOf('_');
                if (sep > 0 && int.TryParse(text[..sep], NumberStyles.Integer, CultureInfo.InvariantCulture, out int x)
                    && int.TryParse(text[(sep + 1)..], NumberStyles.Integer, CultureInfo.InvariantCulture, out int y))
                    tiles.Add(new WorldTile(x, y));
            }
        return (locations, tiles);
    }

    // ---- weather ----

    // The weather as the game reads it - global.weatherDataMap (rain, thunderstorm, duration, phase) and
    // global.smokeDataMap (fog): the save data's sections, or maps of their own when the save had none.
    private static DsMap? Weather => Game.Global["weatherDataMap"].AsDsMap;
    private static DsMap? Smoke => Game.Global["smokeDataMap"].AsDsMap;

    /// <summary>The weather and fog as "weatherJSON|fogJSON"; "" with no game loaded.</summary>
    public static string WeatherState()
        => Weather is { } weather && Smoke is { } smoke ? weather.ToJson() + "|" + smoke.ToJson() : "";

    /// <summary>The host's weather and fog (WeatherState), value by value into our own maps - the game's rain and fog
    /// objects read them from there.</summary>
    public static void WeatherApply(string state)
    {
        int sep = state.IndexOf('|');
        if (Weather is not { } weather || Smoke is not { } smoke || sep < 1)
            return;
        foreach (var (target, json) in new[] { (weather, state[..sep]), (smoke, state[(sep + 1)..]) })
        {
            if (DsMap.FromJson(json) is not { } source)
                continue;
            foreach (GmValue key in source.Keys)
                target[key] = source[key];
            source.Destroy();
        }
    }
}
