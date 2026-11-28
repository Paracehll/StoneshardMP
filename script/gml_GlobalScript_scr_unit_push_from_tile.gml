function scr_unit_push_from_tile(arg0, arg1, arg2 = false)
{
    if (!arg2)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    var _cell_x = arg0;
    var _cell_y = arg1;
    arg0 = (arg0 + 0.5) * 26;
    arg1 = (arg1 + 0.5) * 26;
    
    with (o_controller)
    {
        var _list = __dsDebuggerListCreate();
        collision_point_list(arg0, arg1, o_unit, true, false, _list, false);
        var _count = ds_list_size(_list);
        
        for (var i = 0; i < _count; i++)
        {
            with (ds_list_find_value(_list, i))
            {
                if (is_player())
                    continue;
                
                if (!is_o_NPC_ancestor)
                    continue;
                
                if (grid_x != _cell_x || grid_y != _cell_y)
                    continue;
                
                var _free_tile = scr_free_tile_array(arg0, arg1, 1);
                
                if (is_array(_free_tile) && array_length(_free_tile) > 0)
                    scr_change_coordinat(arg0 + _free_tile[0], arg1 + _free_tile[1], id, true, true, true);
            }
        }
        
        __dsDebuggerListDestroy(_list);
    }
}
