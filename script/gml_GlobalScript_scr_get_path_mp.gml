function scr_get_path_mp(arg0)
{
    return scr_get_path_mp_new(arg0);
    
    if (!instance_exists(arg0))
        return 0;
    
    var list = __dsDebuggerListCreate();
    var place_x = arg0.grid_x + arg0.placelist[0];
    var place_y = arg0.grid_y + arg0.placelist[1];
    var _size = array_length(arg0.placelist);
    
    for (var i = 2; i < _size; i += 2)
    {
        var pos_x = arg0.grid_x + arg0.placelist[i];
        var pos_y = arg0.grid_y + arg0.placelist[i + 1];
        
        if (scr_path_equal(place_x, place_y, pos_x, pos_y, arg0))
        {
            place_x = pos_x;
            place_y = pos_y;
        }
    }
    
    var xx = (place_x * 26) + 13;
    var yy = (place_y * 26) + 13;
    
    if (!arg0.in_grid)
    {
        scr_find_path(xx, yy, list);
        
        if (ds_list_size(list) > 0)
        {
            var _path = ds_list_find_value(list, 0);
            list = __dsDebuggerListDestroy(list);
            return _path;
        }
    }
    
    scr_find_path(xx, yy + 26, list);
    scr_find_path(xx - 26, yy, list);
    scr_find_path(xx + 26, yy, list);
    scr_find_path(xx, yy - 26, list);
    
    if (!object_is_ancestor(arg0.object_index, o_transitions_door))
    {
        scr_find_path(xx + 26, yy + 26, list);
        scr_find_path(xx + 26, yy - 26, list);
        scr_find_path(xx - 26, yy + 26, list);
        scr_find_path(xx - 26, yy - 26, list);
    }
    
    if (ds_list_size(list) > 0)
    {
        var min_path = ds_list_find_value(list, 0);
        
        for (var i = 0; i < ds_list_size(list); i++)
        {
            if (path_get_length(ds_list_find_value(list, i)) < path_get_length(min_path))
                min_path = ds_list_find_value(list, i);
        }
        
        for (var i = 0; i < ds_list_size(list); i++)
        {
            if (ds_list_find_value(list, i) != min_path)
                path_delete(ds_list_find_value(list, i));
        }
        
        list = __dsDebuggerListDestroy(list);
        return min_path;
    }
    else
    {
        list = __dsDebuggerListDestroy(list);
        return -4;
    }
}
