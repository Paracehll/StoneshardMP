randomize();
scr_globalmapCacheInit();
scr_globalmapFogInit();
scr_globalmapPaperInit();
scr_globalmapMountainsInit();
scr_globalmapCloudsInit();

if (!global.is_load_game)
{
    for (var _directionX = -1; _directionX <= 1; _directionX++)
    {
        for (var _directionY = -1; _directionY <= 1; _directionY++)
            scr_globalmapFogUpdate(global.osbrook_x + _directionX, global.osbrook_y + _directionY);
    }
}

var _runicStonesData = scr_glmap_getLocation("RunicStones");

if (!__is_undefined(_runicStonesData))
{
    var _runicStonesX = _runicStonesData.x;
    var _runicStonesY = _runicStonesData.y;
    
    if (scr_globaltile_get("RunicStonesIndex", _runicStonesX, _runicStonesY) == -4)
        scr_globaltile_set("RunicStonesIndex", choose(0, 1, 2), _runicStonesX, _runicStonesY);
}

var _villagesArray = scr_glmap_getLocationByClass("Village");
var _villagesArrayLength = array_length(_villagesArray);

for (var _i = 0; _i < _villagesArrayLength; _i++)
{
    var _villageData = _villagesArray[_i];
    scr_globaltile_modifiers_update(_villageData.x, _villageData.y);
}

var _citiesArray = scr_glmap_getLocationByClass("City");
var _citiesArrayLength = array_length(_citiesArray);

for (var _i = 0; _i < _citiesArrayLength; _i++)
{
    var _cityData = _citiesArray[_i];
    scr_globaltile_modifiers_update(_cityData.x, _cityData.y);
}

if (__is_undefined(ds_map_find_value(global.gameDataMap, "caveInit")))
{
    var _caveArray = scr_glmap_getLocationBySubType("Cave");
    var _caveArrayLength = array_length(_caveArray);
    var _caveCoordArray = array_create(0);
    
    for (var _i = 0; _i < _caveArrayLength; _i++)
    {
        var _caveData = _caveArray[_i];
        var _x = _caveData.x;
        var _y = _caveData.y;
        array_push(_caveCoordArray, [_x, _y]);
    }
    
    var _caveCoordArraySize = array_length(_caveCoordArray);
    
    for (var _i = 0; _i < _caveCoordArraySize; _i++)
    {
        var _caveData = _caveCoordArray[_i];
        var _x = _caveData[0];
        var _y = _caveData[1];
        var _mapZone = scr_globaltile_get("MapZone", _x, _y);
        var _tier = scr_globalmapGetMobTierRangeByMapZone(_mapZone, true).Min;
        scr_globaltile_dungeon_set("dungeon_tier", _tier, _x, _y);
        scr_dungeon_reset_special(_x, _y, true);
        scr_dungeon_boss_init(-4, "", _x, _y);
    }
    
    ds_map_set(global.gameDataMap, "caveInit", true);
}

var _dungeon_list_size = ds_list_size(global.dungeons);

for (var i = 0; i < _dungeon_list_size; i += 2)
{
    var _x = ds_list_find_value(global.dungeons, i);
    var _y = ds_list_find_value(global.dungeons, i + 1);
    
    if ((_x != global.playerGridX || _y != global.playerGridY) && !scr_dungeonGeneratorVersionValidator(_x, _y))
    {
        scr_globaltile_dungeon_set("dungeon_reset", 0, _x, _y);
        
        if (scr_globaltile_dungeon_get("IsSpecial", _x, _y))
            scr_dungeon_reset_special(_x, _y);
        else
            scr_dungeon_reset_preprocess(_x, _y);
    }
    
    if (scr_globaltile_dungeon_get("boss_alive", _x, _y))
    {
        var _boss_type = scr_globaltile_dungeon_get("Boss_Type", _x, _y);
        
        if (__asset_get_index(_boss_type) == -1)
            scr_dungeon_boss_init(-4, "", _x, _y);
    }
}

var _dungeonData = scr_glmap_getLocation("AbadonedCrypt07");
var _globalX = _dungeonData.x;
var _globalY = _dungeonData.y;

if (!scr_quest_get_started("BlackTablet"))
{
    scr_globaltile_dungeon_set("dungeon_is_open", false, _globalX, _globalY);
    scr_globaltile_dungeon_set("is_quest_dungeon", true, _globalX, _globalY);
    scr_globaltile_dungeon_set("black_tablet", true, _globalX, _globalY);
}

for (var _x = 1; _x < (global.worldWidth - 1); _x++)
{
    for (var _y = 1; _y < (global.worldHeight - 1); _y++)
    {
        var _locationTypeSave = scr_globaltile_get("Type", _x, _y, "N/A", global.globaltile_lookup_save);
        
        if (_locationTypeSave != "N/A")
            scr_glmap_addLocation(_x, _y, _locationTypeSave, scr_globaltile_get("Subtype", _x, _y, "N/A", global.globaltile_lookup_save), scr_globaltile_get("Class", _x, _y, "N/A", global.globaltile_lookup_save), scr_globaltile_get("Location", _x, _y, "N/A", global.globaltile_lookup_save));
        
        scr_glmap_caravanAstarGridUpdate(_x, _y);
        scr_glmap_cartGridCellSet(_x, _y);
        
        if (scr_globaltile_get("isOpen", _x, _y) == 2)
        {
            scr_globaltile_set("isOpen", _x, _y, true);
            scr_globaltile_set("isClear", _x, _y, true);
        }
    }
}

scr_globaltile_set("Water", ["River", false, true], 22, 32, 1);
scr_globaltile_location_replace("Wild", "Infrastructure", "Bridge", "ruinedbrige01Steppe", 31, 34);
scr_globaltile_set("Road", ["StoneBridge", 0, 0, -4], 31, 34, 1);
