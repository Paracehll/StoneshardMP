function scr_one_path_move(arg0, arg1 = false, arg2 = 5376, arg3 = true, arg4 = astar_grid_path_skill)
{
    if (!instance_exists(arg0))
        return false;
    
    var _is_change = false;
    var _target_grid_x = arg0.x div 26;
    var _target_grid_y = arg0.y div 26;
    
    if (instance_is(arg0, 3804))
    {
        if (arg0.is_poly_cell)
        {
            var _pos = scr_enemy_poly_cell_near(arg0, arg2.x, arg2.y);
            
            if (is_array(_pos))
            {
                _target_grid_x = _pos[0] div 26;
                _target_grid_y = _pos[1] div 26;
            }
        }
    }
    
    var _newgrid = o_controller.newgrid;
    var _grid = astar_get_cell(_newgrid, _target_grid_x, _target_grid_y);
    
    if (_grid == -1)
        scr_collision_clear(_newgrid, _target_grid_x, _target_grid_y, false);
    
    var _owner_grid = astar_get_cell(_newgrid, arg2.x div 26, arg2.y div 26);
    
    if (_owner_grid == -1)
        scr_selfcell_swap(0, arg2);
    
    var tpath = path_add();
    var _xx = (_target_grid_x * 26) + 13;
    var _yy = (_target_grid_y * 26) + 13;
    var _acess = arg4(_newgrid, tpath, arg2.x, arg2.y, _xx, _yy, 1);
    
    if (_owner_grid == -1)
        scr_selfcell_swap(1, arg2);
    
    scr_skill_call_passive(2921);
    
    if (_acess)
    {
        if (!arg1)
            scr_player_move(path_get_point_x(tpath, 1), path_get_point_y(tpath, 1));
        else
            scr_change_coordinat(path_get_point_x(tpath, 1), path_get_point_y(tpath, 1), arg2);
        
        _is_change = true;
    }
    else if (arg1 && arg3)
    {
        if (is_player(arg2))
        {
            tpath = scr_get_path_mp_simple(arg0);
            
            if (tpath)
            {
                scr_change_coordinat(path_get_point_x(tpath, 1), path_get_point_y(tpath, 1), arg2);
                _is_change = true;
            }
        }
    }
    
    with (o_pass_skill_stay_out)
    {
        target = arg2;
        event_user(3);
    }
    
    scr_skill_call_passive(2218);
    scr_skill_call_buff(8800);
    scr_skill_call_buff(8012);
    scr_skill_call_buff(9439);
    
    if (path_exists(tpath))
        path_delete(tpath);
    
    if (_grid == -1 && instance_exists(arg0))
        scr_collision_add(_newgrid, arg0.x div 26, arg0.y div 26, 1000000, true, -4);
    
    if (_is_change)
    {
        scr_skill_call_buff(6102, arg2);
        scr_skill_call_buff(1663, arg2);
    }
    
    return _is_change;
}
