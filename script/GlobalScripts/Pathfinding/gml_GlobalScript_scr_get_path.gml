function scr_get_path()
{
    var list = __dsDebuggerListCreate();
    var o = i_id;
    var xx = o.grid_x * 26;
    var yy = o.grid_y * 26;
    var mass = -4;
    
    if (!scr_pat_prototype(xx, yy, -1, 0))
        ds_list_add(list, xx - 26, yy);
    
    if (!scr_pat_prototype(xx, yy, 0, -1))
        ds_list_add(list, xx, yy - 26);
    
    if (!scr_pat_prototype(xx, yy, 1, 0))
        ds_list_add(list, xx + 26, yy);
    
    if (!scr_pat_prototype(xx, yy, 0, 1))
        ds_list_add(list, xx, yy + 26);
    
    if (!scr_pat_prototype(xx, yy, 1, 1))
        ds_list_add(list, xx + 26, yy + 26);
    
    if (!scr_pat_prototype(xx, yy, 1, 1))
        ds_list_add(list, xx + 26, yy + 26);
    
    if (!scr_pat_prototype(xx, yy, -1, 1))
        ds_list_add(list, xx - 26, yy + 26);
    
    if (!scr_pat_prototype(xx, yy, 1, -1))
        ds_list_add(list, xx + 26, yy - 26);
    
    if (ds_list_size(list) > 0)
    {
        var min_x = ds_list_find_value(list, 0);
        var min_y = ds_list_find_value(list, 1);
        
        for (var i = 0; i < ds_list_size(list); i += 2)
        {
            if (point_distance(o_player.x, o_player.y, ds_list_find_value(list, i), ds_list_find_value(list, i + 1)) < point_distance(o_player.x, o_player.y, min_x, min_y))
            {
                min_x = ds_list_find_value(list, i);
                min_y = ds_list_find_value(list, i + 1);
            }
        }
        
        mass[0] = min_x;
        mass[1] = min_y;
    }
    
    return mass;
}
