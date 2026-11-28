function scr_globaltile_set_ValidCoordList(arg0, arg1, arg2)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var gTile = ds_grid_get(global.terrainGrid, arg1, arg2);
    var _array = [];
    
    if (!is_array(arg0))
    {
        var _size = ds_list_size(arg0);
        
        for (var a = 0; a < _size; a++)
            _array[a] = ds_list_find_value(arg0, a);
    }
    else
    {
        _array = arg0;
    }
    
    ds_map_add(gTile, "ValidCoordList", _array);
}
