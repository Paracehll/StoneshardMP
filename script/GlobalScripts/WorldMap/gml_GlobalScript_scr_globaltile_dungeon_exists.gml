function scr_globaltile_dungeon_exists(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _tileTag = scr_globaltile_get_tile_tag(arg0, arg1);
    var _tileMap = ds_map_find_value(global.globalmapLocationsDataMap, _tileTag);
    var _exists = false;
    
    if (!__is_undefined(_tileMap))
    {
        var _dungeonMap = ds_map_find_value(_tileMap, "dungeon");
        
        if (!__is_undefined(_dungeonMap))
            _exists = true;
    }
    
    return _exists;
}
