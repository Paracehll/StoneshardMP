function scr_check_collision_not_enemy_around(arg0, arg1)
{
    var _grid_x = arg0 div 26;
    var _grid_y = arg1 div 26;
    
    if (scr_pat_prototype(arg0, arg1, 0, 0) || ds_grid_get_ext(o_controller.posgrid, _grid_x, _grid_y))
        return true;
    else if ((scr_pat_prototype(arg0, arg1, 0, 1) && !scr_tile_check_enemy(_grid_x, _grid_y + 1)) && (scr_pat_prototype(arg0, arg1, 0, -1) && !scr_tile_check_enemy(_grid_x, _grid_y - 1)) && (scr_pat_prototype(arg0, arg1, 1, 0) && !scr_tile_check_enemy(_grid_x + 1, _grid_y)) && (scr_pat_prototype(arg0, arg1, -1, 0) && !scr_tile_check_enemy(_grid_x - 1, _grid_y)))
        return true;
    
    return false;
}
