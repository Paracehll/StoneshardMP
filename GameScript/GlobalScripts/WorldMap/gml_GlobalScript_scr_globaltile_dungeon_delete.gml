function scr_globaltile_dungeon_delete(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _dungeonMap = scr_globaltile_get("dungeon", arg1, arg2, -1, global.globaltile_lookup_save);
    
    if (_dungeonMap != -1)
    {
        var _value = ds_map_find_value(_dungeonMap, arg0);
        
        if (!__is_undefined(_value))
            ds_map_delete(_dungeonMap, arg0);
    }
}
