function scr_use_skill_or_not(arg0 = skill, arg1 = target, arg2 = true)
{
    if (!arg1)
        arg1 = target;
    
    if (!instance_exists(arg1))
        return 0;
    
    var _can_use = true;
    var R = scr_enemy_skill_range_get(arg0, id);
    var _branch = scr_get_value_Dmap(arg0, "Branch");
    var _class = scr_get_value_Dmap(arg0, "Class");
    
    if (_class != "attack")
    {
        var _vision_validate = scr_enemy_can_attack_from_FOV(arg1, id);
        
        if (!_vision_validate)
            return 0;
        
        var _losgrid_value = -4;
        var _raycast_validate = false;
        var _enemy_x = grid_x;
        var _enemy_y = grid_y;
        var _raycast_x = x;
        var _raycast_y = y;
        var _from_position = scr_enemy_poly_cell_near(id, arg1.x, arg1.y);
        
        if (is_array(_from_position))
        {
            _raycast_x = _from_position[0];
            _raycast_y = _from_position[1];
        }
        
        if (!is_poly_cell)
        {
            with (o_controller)
            {
                _losgrid_value = ds_grid_get_ext(wallgrid, _enemy_x, _enemy_y, 0);
                ds_grid_set_ext(wallgrid, _enemy_x, _enemy_y, 0);
            }
            
            _raycast_validate = scr_projectile_have_barriers(_raycast_x, _raycast_y, arg1.x, arg1.y);
            
            with (o_controller)
            {
                if (_losgrid_value != -4)
                    ds_grid_set_ext(wallgrid, _enemy_x, _enemy_y, _losgrid_value);
            }
        }
        else
        {
            var _placelist_count = array_length(placelist);
            var _losgrid_values = array_create(_placelist_count div 2, -4);
            var _placelist = placelist;
            
            with (o_controller)
            {
                for (var i = 0; i < _placelist_count; i += 2)
                {
                    _losgrid_values[i div 2] = ds_grid_get_ext(wallgrid, _enemy_x + _placelist[i], _enemy_y + _placelist[i + 1], 0);
                    ds_grid_set_ext(wallgrid, _enemy_x + _placelist[i], _enemy_y + _placelist[i + 1], 0);
                }
            }
            
            _raycast_validate = scr_projectile_have_barriers(_raycast_x, _raycast_y, arg1.x, arg1.y);
            
            if (_raycast_validate)
            {
                for (var i = 0; i < _placelist_count; i += 2)
                {
                    var _ext_check = scr_projectile_have_barriers((_enemy_x + _placelist[i]) * 26, (_enemy_y + _placelist[i + 1]) * 26, arg1.x, arg1.y);
                    
                    if (!_ext_check)
                    {
                        _raycast_validate = false;
                        break;
                    }
                }
            }
            
            with (o_controller)
            {
                for (var i = 0; i < _placelist_count; i += 2)
                {
                    if (_losgrid_values[i div 2] != -4)
                        ds_grid_set_ext(wallgrid, _enemy_x + _placelist[i], _enemy_y + _placelist[i + 1], _losgrid_values[i div 2]);
                }
            }
        }
        
        if (_raycast_validate)
            return 0;
    }
    
    if (arg0 == "Battering_Ram")
    {
        if (Armor_Type == "Heavy")
            R -= 1;
        else if (Armor_Type == "Light")
            R += 1;
    }
    
    if (scr_get_value_Dmap(arg0, "is_movement"))
    {
        _can_use = false;
        var _is_collision = scr_pat_prototype(arg1.x, arg1.y, 0, 0);
        
        if (_is_collision)
            scr_selfcell_swap(0, arg1);
        
        if (!scr_is_ground(arg1.x, arg1.y))
            _can_use = false;
        else if (scr_path_filter_simple(x, y, arg1.x, arg1.y, id, R) && scr_path_raycast_filter(x, y, arg1.x, arg1.y, arg1))
            _can_use = true;
        
        if (_is_collision)
            scr_selfcell_swap(1, arg1);
        
        if (!ds_list_empty(lock_turn))
            _can_use = false;
    }
    
    if (!ds_list_empty(lock_spells) && _class == "spell")
        _can_use = false;
    
    if (!ds_list_empty(lock_skills) && _class == "skill")
        _can_use = false;
    
    if (scr_is_ground_unit(x, y) == -1)
        _can_use = false;
    
    if (_class == "attack")
        _can_use = ds_list_empty(lock_attack);
    
    var _point = scr_get_value_Dmap(arg0, "Target");
    
    if (_point == "Target Object")
    {
        if (instance_is(arg1, 3804) && scr_instance_exists_in_list(5233, arg1.buffs))
            _can_use = false;
    }
    
    if (isCrossbowmanEnemy && !crossbowIsLoaded)
    {
        if (_branch == "ranged")
            _can_use = false;
    }
    
    var _list_cat = scr_get_value_Dmap(arg0, "Category");
    
    if (_list_cat != 0 && _can_use)
    {
        if ((ds_list_find_index(_list_cat, "Charge") != -1 && arg0 != "Wicked_Hunt" && arg0 != "Murk_Strike" && arg0 != "Rapid_Flight" && arg0 != "Lion_Charge") || arg0 == "Dash")
        {
            var _dash_path = scr_unit_dash_get_point_range(id, arg1.x, arg1.y, R, astar_grid_path_skill, 1, true);
            var _dash_path_count = path_get_number(_dash_path);
            
            for (var j = 0; j < _dash_path_count; j++)
            {
                var _x = path_get_point_x(_dash_path, j);
                var _y = path_get_point_y(_dash_path, j);
                
                if (scr_enemy_tile_is_trap(_x, _y, false, false))
                {
                    _can_use = false;
                    break;
                }
            }
            
            path_delete(_dash_path);
        }
    }
    
    if (_can_use)
    {
        if (MP >= scr_get_value_Dmap(arg0, "MP"))
        {
            var _in_grid, _grid_x, _grid_y;
            
            with (o_controller)
            {
                _grid_x = arg1.x / 26;
                _grid_y = arg1.y / 26;
                _in_grid = ds_grid_get(wallgrid, _grid_x, _grid_y);
                
                if (_in_grid && arg1.object_index == o_runic_boulder)
                    wallgrid_remove(_grid_x, _grid_y, 1);
            }
            
            var _target_final = arg1;
            var _extra_val = true;
            
            if (arg0 == "Boulder_Toss")
            {
                if (instance_exists(target))
                    _target_final = target;
                
                _extra_val = scr_can_interract(arg1, R, 0);
            }
            
            if (_point == "No Target" || scr_tile_distance_min(_target_final, id) <= 1 || (scr_can_interract(_target_final, R, 0) && _extra_val))
            {
                if (_in_grid)
                    wallgrid_add(_grid_x, _grid_y, 1);
                
                var _KD_validate = scr_get_value_Dmap(arg0, "KD") == 0;
                
                if (_KD_validate)
                {
                    if (arg2)
                        skill = arg0;
                    
                    return 1;
                }
            }
        }
    }
    
    return 0;
}
