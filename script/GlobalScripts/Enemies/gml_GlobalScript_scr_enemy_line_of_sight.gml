function scr_enemy_line_of_sight(arg0, arg1, arg2, arg3)
{
    with (arg0)
    {
        var _x1 = grid_x;
        var _y1 = grid_y;
        var _walls = o_controller.wallgrid;
        var _astar = o_controller.newgrid;
        var _light_grid = global.__light_grid;
        var _is_npc = is_o_NPC_ancestor;
        
        if (_is_npc && state == "work")
        {
            if (ds_grid_get_ext(_walls, _x1, _y1, 0) != 0)
            {
                var _npc_target = target;
                
                if (instance_exists(_npc_target))
                {
                    _x1 = _npc_target.grid_x;
                    _y1 = _npc_target.grid_y;
                }
            }
        }
        
        los_dbg_x1 = _x1;
        los_dbg_y1 = _y1;
        los_dbg_x2 = arg1;
        los_dbg_y2 = arg2;
        
        if (!ds_grid_get_ext(_light_grid, arg1, arg2))
        {
            var _distance = scr_tile_distance_xy(_x1, _y1, arg1, arg2, true);
            
            if (_distance > currentVSN)
                return false;
        }
        
        if (arg3 == 0)
            return true;
        
        var _clear_final_cell = false;
        
        if (astar_get_cell(_astar, arg1, arg2) == -1)
        {
            _clear_final_cell = true;
            scr_collision_clear(_astar, arg1, arg2, false);
        }
        
        var resul = !scr_raycast_mod(_x1, _y1, arg1, arg2, raycast_callback_LOS, arg3);
        
        if (_clear_final_cell)
            scr_collision_add(_astar, arg1, arg2, 1000000, true, -4);
        
        return resul;
    }
    
    return false;
}
