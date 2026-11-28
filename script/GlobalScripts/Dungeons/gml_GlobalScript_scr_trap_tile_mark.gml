function scr_trap_tile_mark(arg0 = id)
{
    if (isUndead)
        exit;
    
    with (arg0)
    {
        var _trap_count = ds_list_size(trap_found_list);
        
        for (var i = 0; i < _trap_count; i++)
        {
            var _tile = ds_list_find_value(trap_found_list, i);
            
            if (!instance_exists(_tile) || _tile.is_disarm)
                continue;
            
            if (!scr_enemy_is_mark_trap(_tile))
                continue;
            
            var _trap_list = _tile.placelist;
            var _count = array_length(_trap_list);
            
            for (var j = 0; j < _count; j += 2)
                scr_collision_add(o_controller.newgrid, _tile.grid_x + _trap_list[j], _tile.grid_y + _trap_list[j + 1], 32, false);
        }
    }
}
