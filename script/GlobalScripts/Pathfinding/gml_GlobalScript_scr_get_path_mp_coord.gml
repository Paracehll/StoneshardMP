function scr_get_path_mp_coord(arg0, arg1)
{
    var list = __dsDebuggerListCreate();
    var xx = arg0;
    var yy = arg1;
    scr_find_path(xx, yy, list);
    
    if (ds_list_size(list) == 0)
    {
        scr_find_path(xx - 26, yy, list);
        scr_find_path(xx + 26, yy, list);
        scr_find_path(xx, yy - 26, list);
        scr_find_path(xx, yy + 26, list);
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
