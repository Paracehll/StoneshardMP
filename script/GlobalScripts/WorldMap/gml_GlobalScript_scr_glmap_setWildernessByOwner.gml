function scr_glmap_setWildernessByOwner(arg0, arg1 = 0)
{
    var _len = ds_list_size(global.settlementOwnerList);
    
    for (var i = 0; i < _len; i++)
    {
        var _list = ds_list_find_value(global.settlementOwnerList, i);
        var _listOwner = _list[UnknownEnum.Value_0];
        
        if (_listOwner == arg0)
        {
            var _location = _list[UnknownEnum.Value_1];
            var coord = scr_glmap_getLocation(_location);
            var _influence = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, coord.x, coord.y), "SpawnerSettings"), "Influence");
            __show_debug_message(_influence);
            scr_glmap_setWildernessSettlement(coord.x, coord.y, _influence, arg1);
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
