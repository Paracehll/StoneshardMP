function scr_get_path_mp_simple(arg0)
{
    var list = __dsDebuggerListCreate();
    var place_x = argument[0].x div 26;
    var place_y = argument[0].y div 26;
    var xx = (place_x * 26) + 13;
    var yy = (place_y * 26) + 13;
    scr_find_path(xx, yy + 26, list);
    scr_find_path(xx - 26, yy, list);
    scr_find_path(xx + 26, yy, list);
    scr_find_path(xx, yy - 26, list);
    scr_find_path(xx + 26, yy + 26, list);
    scr_find_path(xx + 26, yy - 26, list);
    scr_find_path(xx - 26, yy + 26, list);
    scr_find_path(xx - 26, yy - 26, list);
    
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
