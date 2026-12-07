function scr_globaltile_dungeon_get(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY, arg3 = -4)
{
    if (0 || global.playerGridX == -4)
        return arg3;
    
    var _tileTag = scr_globaltile_get_tile_tag(arg1, arg2);
    var _tileMap = ds_map_find_value(global.globalmapLocationsDataMap, _tileTag);
    var _value = undefined;
    
    if (!__is_undefined(_tileMap))
    {
        var _dungeonMap = ds_map_find_value(_tileMap, "dungeon");
        
        if (!__is_undefined(_dungeonMap))
            _value = ds_map_find_value(_dungeonMap, arg0);
    }
    
    return __is_undefined(_value) ? arg3 : _value;
}
