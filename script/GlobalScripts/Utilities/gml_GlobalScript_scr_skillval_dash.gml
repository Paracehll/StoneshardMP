function scr_skillval_dash(arg0, arg1, arg2)
{
    with (arg1)
    {
        if (object_index == o_proselyte_cherub_axe || object_index == o_proselyte_cherub_spear)
            continue;
        
        var _range = scr_enemy_skill_range_get(arg0, id);
        var _target_x = target.x;
        var _target_y = target.y;
        
        if (skill_move_coords != -4)
        {
            _target_x = skill_move_coords[0];
            _target_y = skill_move_coords[1];
        }
        
        var _result = scr_unit_dash_get_point_range(id, _target_x, _target_y, _range, astar_grid_path_skill);
        
        if (_result == -4)
        {
            return -20;
        }
        else
        {
            skill_target = instance_create_depth(_result[0], _result[1], depth, o_move_target);
            dash_temp_target = skill_target;
        }
    }
    
    return 0;
}
