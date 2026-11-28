depth = room_height;
startTime = current_time;
endTime = undefined;
persistent = false;
failCount = 0;
countTime = startTime;
event_user(11);
var showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Функции и нейминги:" + string(showTime));
instance_destroy(o_black_overlay);

if (global.globalmaptest > 0)
{
    roomChangerOverlay = scr_guiCreateSimple(global.guiBaseContainerVisible, 4019);
    
    with (roomChangerOverlay)
    {
        roomStartEvent = false;
        image_alpha = 1;
    }
}

var seed = global.seed;
random_set_seed(seed);
__show_debug_message("SEED: " + string(seed));

if (!global.is_load_game)
{
    global.playerGridX = 0;
    global.playerGridY = 0;
}

global.terrainGrid = __dsDebuggerGridCreate(room_width div 52, room_height div 52);
ds_grid_clear(global.terrainGrid, -1);
global.locationMap = __dsDebuggerMapCreate();
global.locationMapType = __dsDebuggerMapCreate();
global.locationMapClass = __dsDebuggerMapCreate();
global.locationMapSubtype = __dsDebuggerMapCreate();
global.locationMapName = __dsDebuggerMapCreate();
global.worldWidth = ds_grid_width(global.terrainGrid);
global.worldHeight = ds_grid_height(global.terrainGrid);
global.minimap_is_on = false;
scr_globalmapBatchInit();
global.dungeons = __dsDebuggerListCreate();
global.settlementOwnerList = __dsDebuggerListCreate();
zoneGridList = __dsDebuggerListCreate();
roadCollision = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
customTreeWeight = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
validForest = false;
ds_grid_clear(global.terrainGrid, -4);
scr_glmap_setUniqueSprite(8370);
var t_road = layer_tilemap_get_id(layer_get_id("RoadCollision"));
var t_biomes = layer_tilemap_get_id(layer_get_id("Biomes"));
var t_sea = layer_tilemap_get_id(layer_get_id("Sea"));
var t_steppe = layer_tilemap_get_id(layer_get_id("Steppe"));
var t_snow = layer_tilemap_get_id(layer_get_id("Snow"));
var t_mapBorder = layer_tilemap_get_id(layer_get_id("LocalBorders"));
var t_tree_weight = layer_tilemap_get_id(layer_get_id("ThreePresetLayer"));
var t_mapZoneArray = ["map_osbrook", "map_mannshire", "map_brynn", "map_rottenwillow", "map_abbey", "map_oldhomestead", "map_freevalley", "map_plaguevillage"];
var startX = global.glmapStartX;
var startY = global.glmapStartY;
var endX = global.glmapEndX;
var endY = global.glmapEndY;
var lastNorthTile = 340;
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Объявление переменных:" + string(showTime));

for (var _x = startX; _x <= endX; _x++)
{
    for (var _y = startY; _y <= endY; _y++)
    {
        var _tile = __dsDebuggerMapCreate();
        ds_map_add(_tile, "x", _x);
        ds_map_add(_tile, "y", _y);
        ds_map_add(_tile, "Collision", false);
        ds_map_add(_tile, "Type", "Wild");
        ds_map_add(_tile, "Subtype", "WildFree");
        ds_map_add(_tile, "Preset", "N/A");
        ds_map_add(_tile, "Forest", UnknownEnum.Value_0);
        ds_map_add(_tile, "Road", ["None", false, false, -4]);
        ds_map_add(_tile, "seed", irandom(10000));
        ds_map_add(_tile, "Trade_Seed", irandom(10000));
        ds_map_add(_tile, "presetSeed", irandom(10000));
        ds_map_add(_tile, "growSeed", irandom(10000));
        ds_map_add(_tile, "mobsSeed", irandom(10000));
        ds_map_add(_tile, "containersSeed", irandom(10000));
        ds_map_add(_tile, "Savezone", false);
        ds_map_add(_tile, "DecorationType", "N/A");
        ds_map_add(_tile, "Decoration", "N/A");
        var rm = -4;
        
        switch (tilemap_get(t_biomes, _x, _y))
        {
            case 2:
                ds_map_add(_tile, "Biome", "Steppe");
                rm = 31;
                break;
            
            case 3:
                ds_map_add(_tile, "Biome", "Pine");
                rm = 32;
                break;
            
            case 4:
                ds_map_add(_tile, "Biome", "Tundra");
                rm = 33;
                break;
            
            case 5:
                ds_map_add(_tile, "Biome", "Snow");
                rm = 34;
                break;
            
            case 6:
                ds_map_add(_tile, "Biome", "HalfSnow");
                rm = 34;
                break;
            
            case 7:
                ds_map_add(_tile, "Biome", "Mount");
                break;
            
            case 8:
                ds_map_add(_tile, "Biome", "Sea");
                rm = 297;
                break;
            
            case 1:
            default:
                ds_map_add(_tile, "Biome", "Middle");
                rm = 30;
                break;
        }
        
        var _arrayLen = array_length(t_mapZoneArray);
        ds_map_add(_tile, "MapZone", "None");
        
        for (var i = 0; i < _arrayLen; i++)
        {
            var _mapZone = t_mapZoneArray[i];
            var _tileMapId = layer_tilemap_get_id(layer_get_id(_mapZone));
            
            if (tilemap_get(_tileMapId, _x, _y) == 1)
            {
                ds_map_set(_tile, "MapZone", _mapZone);
                break;
            }
        }
        
        var spawnerSettings = __dsDebuggerMapCreate();
        var biome = ds_map_find_value(_tile, "Biome");
        
        if (biome == "Sea" || biome == "Mount")
        {
            ds_map_add(spawnerSettings, "AmbushChance", 0);
            ds_map_add(spawnerSettings, "LevelRange", new Range(0, 0));
            ds_map_add(spawnerSettings, "Wilderness", 100);
            ds_map_add(spawnerSettings, "Influence", 0);
            ds_map_add_map(spawnerSettings, "NpcSpawnChance", GetMobList(0));
        }
        else
        {
            ds_map_add(spawnerSettings, "AmbushChance", 3);
            ds_map_add(spawnerSettings, "LevelRange", new Range(1, 5));
            ds_map_add(spawnerSettings, "Wilderness", 100);
            ds_map_add(spawnerSettings, "Influence", 6);
            ds_map_add_map(spawnerSettings, "NpcSpawnChance", GetMobList(1));
        }
        
        ds_map_add_map(_tile, "SpawnerSettings", spawnerSettings);
        
        if (tilemap_get(t_sea, _x, _y) > 0)
        {
            var tileSprite = tilemap_get(t_sea, _x, _y);
            var class = "";
            
            switch (tileSprite)
            {
                case 1:
                    class = "SouthEast";
                    rm = 368;
                    break;
                
                case 2:
                    class = "SouthWest";
                    rm = 367;
                    break;
                
                case 3:
                    class = "south";
                    rm = 366;
                    break;
                
                case 4:
                    class = "NorthEast";
                    rm = 361;
                    break;
                
                case 5:
                    class = "east";
                    rm = 360;
                    break;
                
                case 7:
                    class = "SouthEastOutside";
                    rm = 369;
                    break;
                
                case 8:
                    class = "NorthWest";
                    rm = 363;
                    break;
                
                case 10:
                    class = "west";
                    rm = 370;
                    break;
                
                case 11:
                    class = "SouthWestOutside";
                    rm = 362;
                    break;
                
                case 12:
                    lastNorthTile = getUnicArrayElement([340, 355, 359], lastNorthTile);
                    rm = lastNorthTile;
                    class = "north";
                    break;
                
                case 13:
                    class = "NorthEastOutside";
                    rm = 365;
                    break;
                
                case 14:
                    class = "NorthWestOutside";
                    rm = 364;
                    break;
                
                case 15:
                    rm = 297;
                    break;
            }
            
            if (class != "")
                ds_map_add(_tile, "ShoreDirection", class);
        }
        
        ds_map_add(_tile, "room_type", room_get_name(rm));
        ds_grid_set(global.terrainGrid, _x, _y, _tile);
        
        if (tilemap_get(t_sea, _x, _y) > 0)
        {
            var tileSprite = tilemap_get(t_sea, _x, _y);
            scr_glmap_addSprite(_x * 52, _y * 52, 14045, UnknownEnum.Value_4, tileSprite);
            var waterTile;
            
            switch (tileSprite)
            {
                case 0:
                case 2:
                case 3:
                case 5:
                case 6:
                case 7:
                case 9:
                case 11:
                case 13:
                case 14:
                case 15:
                    waterTile = ["Sea", true, true];
                    break;
                
                case 4:
                case 12:
                    waterTile = ["Sea", false, true];
                    break;
                
                case 10:
                    waterTile = ["Sea", true, false];
                    break;
                
                case 8:
                case 1:
                default:
                    waterTile = ["Sea", false, false];
                    break;
            }
            
            ds_map_add(_tile, "Water", waterTile);
        }
        else
        {
            ds_map_add(_tile, "Water", ["None", false, false]);
        }
        
        if (tilemap_get(t_steppe, _x, _y) > 0)
            scr_glmap_addSprite(_x * 52, _y * 52, 7351, UnknownEnum.Value_1, tilemap_get(t_steppe, _x, _y));
        
        if (tilemap_get(t_snow, _x, _y) > 0)
            scr_glmap_addSprite(_x * 52, _y * 52, 14836, UnknownEnum.Value_0, tilemap_get(t_snow, _x, _y));
        
        if (tilemap_get(t_mapBorder, _x, _y) > 0)
            scr_glmap_addSprite(_x * 52, _y * 52, 16580, UnknownEnum.Value_12, tilemap_get(t_mapBorder, _x, _y));
        
        if (tilemap_get(t_road, _x, _y) > 0)
            ds_grid_set(roadCollision, _x, _y, tilemap_get(t_road, _x, _y));
        
        if (tilemap_get(t_tree_weight, _x, _y) > 0)
            ds_grid_set(customTreeWeight, _x, _y, tilemap_get(t_tree_weight, _x, _y));
    }
}

layer_tilemap_destroy(t_road);
layer_tilemap_destroy(t_biomes);
layer_tilemap_destroy(t_sea);
layer_tilemap_destroy(t_steppe);
layer_tilemap_destroy(t_snow);
layer_tilemap_destroy(t_mapBorder);
layer_tilemap_destroy(t_tree_weight);
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("TileMap/DSMap:" + string(showTime));
event_user(13);
showTime = (current_time - countTime) / 1000;
countTime = current_time;
__show_debug_message("Структуры:" + string(showTime));

with (o_glake)
    event_user(0);

with (o_globalmap_water)
    event_user(0);

with (o_globalmap_mount)
    event_user(0);

with (o_globalmap_rocks)
    event_user(0);

event_user(5);

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_4 = 4,
    Value_12 = 12
}
