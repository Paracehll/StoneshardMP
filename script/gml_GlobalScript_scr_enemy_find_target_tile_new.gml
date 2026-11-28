function scr_enemy_find_target_tile_new(arg0 = false)
{
    var is_undead = isUndead;
    var is_proselyte = faction_key == "Vampire";
    var _is_flying = is_flying;
    var _is_flee = state == "flee";
    var _is_player_cell_clear_force = true;
    
    if (!is_o_NPC_ancestor && _is_flee)
        _is_player_cell_clear_force = false;
    
    scr_selfcell_swap(0, id);
    
    if (is_poly_cell)
        scr_enemy_poly_cell_clear(x div 26, y div 26);
    
    if (_is_player_cell_clear_force)
        scr_selfcell_swap(0);
    
    if (!is_undead)
        scr_trap_tile_mark();
    
    scr_enemy_doors_mark();
    
    if (_is_flee)
        scr_enemy_flee_mark();
    
    grid_x = x div 26;
    grid_y = y div 26;
    var my_id = id;
    var _target = target;
    var is_target_exists = instance_exists(_target);
    var _is_target_unit = false;
    var distance_to_target = 999999;
    var _target_visible = false;
    
    if (is_target_exists)
    {
        _is_target_unit = object_is_ancestor(_target.object_index, o_unit);
        distance_to_target = scr_tile_distance(id, target);
        _target_visible = scr_enemy_vision_check(target, id);
    }
    
    var range_max = range;
    var _range = ceil(range_max * 0.7);
    var is_ranger = is_shoot;
    var _is_mage = is_mage;
    var _is_mage_skills_on_kd = true;
    
    if (_is_mage)
    {
        var _accum_range = 0;
        var _accum_count = 0;
        var _range_average = 0;
        var _range_check_kd = -1;
        var _skill_count = array_length(skill_active_set);
        
        for (var i = 0; i < _skill_count; i++)
        {
            var _skill_key = skill_active_set[i];
            var _skill = ds_map_find_value(map_skills, _skill_key);
            var _skill_kd = ds_map_find_value(_skill, "KD");
            var _skill_range = scr_enemy_skill_range_get(_skill_key, id);
            var _skill_mp = ds_map_find_value(_skill, "MP");
            
            if (_skill_kd == 0 && MP > _skill_mp)
            {
                _range_check_kd = max(_range_check_kd, _skill_range);
                _is_mage_skills_on_kd = false;
            }
            
            _accum_range += _skill_range;
            _accum_count++;
        }
        
        _range_average = _accum_range / _accum_count;
        
        if (_range_check_kd == -1)
            range_max = _range_average;
        else
            range_max = _range_check_kd;
        
        _range = range_max * 0.7;
    }
    
    var can_use_spell = true;
    
    if (can_use_spell)
    {
        if (instance_exists(target) && state == "attack")
        {
            if (scr_tile_distance(id, target) == 1)
                can_use_spell = false;
        }
    }
    
    if (!can_use_spell && _is_mage_skills_on_kd)
        can_use_spell = true;
    
    var keep_distance = is_ranger || (_is_mage && can_use_spell);
    var _can_attack_from_FOV = scr_enemy_can_attack_from_FOV(_target, id, true);
    
    if (keep_distance)
    {
        if (!_can_attack_from_FOV)
            keep_distance = false;
    }
    
    if (keep_distance)
    {
        if (scr_is_ground(x, y) <= 0)
            keep_distance = false;
    }
    
    is_keep_distance = keep_distance;
    var _stay_force = range_stay_force;
    range_stay_force = false;
    var have_knockback = false;
    var target_have_knockback = false;
    
    if (Knockback_Chance > 0)
        have_knockback = true;
    else
        have_knockback = haveKnockbackSkills;
    
    if (is_target_exists)
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            with (target)
            {
                if (Knockback_Chance > 0)
                {
                    target_have_knockback = true;
                }
                else if (!is_player())
                {
                    target_have_knockback = haveKnockbackSkills;
                }
                else
                {
                    with (o_skill)
                    {
                        if (is_knockback)
                        {
                            target_have_knockback = true;
                            break;
                        }
                    }
                }
            }
        }
    }
    
    var on_mark_tile = scr_aoe_escape_mark_check(grid_x, grid_y, true);
    
    if (is_poly_cell && !on_mark_tile)
    {
        var _placelist_count = array_length(placelist);
        
        for (var i = 0; i < _placelist_count; i += 2)
        {
            if (scr_aoe_escape_mark_check(grid_x + placelist[i], grid_y + placelist[i + 1], true))
            {
                on_mark_tile = true;
                break;
            }
        }
    }
    
    var escape_from_aoe = false;
    var efa_x = -1;
    var efa_y = -1;
    var efa_sx = -1;
    var efa_sy = -1;
    var near_distance = 1000000;
    var optimal_distance = near_distance;
    
    if (!is_undead && on_mark_tile && !_is_flying)
    {
        escape_from_aoe = true;
        
        with (AOE_escape_data)
        {
            self.near_distance = near_distance;
            self.optimal_distance = optimal_distance;
            self.is_target_exists = is_target_exists;
            self.keep_distance = keep_distance;
            range = _range;
            self.range_max = range_max;
            escape.x = efa_x;
            escape.y = efa_y;
            sub_escape.x = efa_sx;
            sub_escape.y = efa_sy;
            scan_continue = false;
        }
        
        scr_enemy_AOE_escape_scan(global.enemy_scan_tiles_1);
        
        if (AOE_escape_data.scan_continue)
            scr_enemy_AOE_escape_scan(global.enemy_scan_tiles_2);
        
        if (AOE_escape_data.scan_continue)
            scr_enemy_AOE_escape_scan(global.enemy_scan_tiles_3);
        
        if (AOE_escape_data.scan_continue)
            scr_enemy_AOE_escape_scan(global.enemy_scan_tiles_4);
        
        if (AOE_escape_data.scan_continue)
            scr_enemy_AOE_escape_scan(global.enemy_scan_tiles_5);
        
        with (AOE_escape_data)
        {
            near_distance = self.near_distance;
            optimal_distance = self.optimal_distance;
            efa_x = escape.x;
            efa_y = escape.y;
            efa_sx = sub_escape.x;
            efa_sy = sub_escape.y;
        }
        
        if (efa_x != -1 && efa_sx != -1)
        {
            var _d1 = scr_tile_distance_xy(grid_x, grid_y, efa_x, efa_y, true);
            var _d2 = scr_tile_distance_xy(grid_x, grid_y, efa_sx, efa_sy, true);
            var _xc = efa_x;
            var _yc = efa_y;
            
            if (_d1 == 1)
            {
                _xc = efa_x;
                _yc = efa_y;
            }
            
            if (_d2 == 1)
            {
                _xc = efa_sx;
                _yc = efa_sy;
            }
            
            efa_x = _xc;
            efa_y = _yc;
        }
        
        if (efa_x == -1)
        {
            if (efa_sx == -1)
            {
                escape_from_aoe = false;
            }
            else
            {
                efa_x = efa_sx;
                efa_y = efa_sy;
            }
        }
    }
    
    var cx = grid_x;
    var cy = grid_y;
    var pfx = -1;
    var pfy = -1;
    var is_pf = false;
    var astar_x = -4;
    var astar_y = -4;
    var search_cell = false;
    var _aoe_escape_path_validate = false;
    var _target_path_find = true;
    var _aoe_extra_x = 0;
    var _aoe_extra_y = 0;
    var astar_factor = 3;
    
    if (escape_from_aoe)
    {
        pfx = efa_x * 26;
        pfy = efa_y * 26;
        is_pf = true;
        astar_factor = 30;
        pf_aoe_escape = true;
        _target_path_find = false;
        
        if (is_target_exists)
        {
            _aoe_escape_path_validate = true;
            _target_path_find = true;
        }
    }
    
    if (_target_path_find)
    {
        if (is_target_exists)
        {
            pfx = target.x;
            pfy = target.y;
            is_pf = true;
            search_cell = true;
            
            if (state == "attack" || state == "npc combat")
            {
                if (is_enemy_2step)
                {
                    pfx = (enemy_2step_x * 26) + 1;
                    pfy = (enemy_2step_y * 26) + 1;
                }
            }
            
            if (is_ranger || (_is_mage && can_use_spell))
            {
                if (scr_enemy_range_tile_can_search(id))
                {
                    var _ranger_range = min(currentVSN, range);
                    var _tile_coordinates = scr_enemy_range_tile_find(target, range * global.range_tile_search_max_factor, range * global.range_tile_search_threshold_factor, id);
                    pfx = _tile_coordinates[0];
                    pfy = _tile_coordinates[1];
                    pfx *= 26;
                    pfy *= 26;
                }
            }
            
            if (_aoe_escape_path_validate)
            {
                _aoe_extra_x = pfx;
                _aoe_extra_y = pfy;
                pfx = efa_x * 26;
                pfy = efa_y * 26;
            }
        }
    }
    
    var _broken_extra_validate = instance_exists(o_runic_boulder) || instance_exists(o_stone_spikes_instance);
    var _broken_extra_x = -4;
    var _broken_extra_y = -4;
    
    if (is_pf)
    {
        scr_pathfind_enemy_begin();
        var count_a = 0;
        var _path_result = pathfind_script(o_controller.cleangrid, temppath, x, y, pfx, pfy, true);
        
        if (_path_result)
        {
            astar_x = path_get_point_x(temppath, 1) div 26;
            astar_y = path_get_point_y(temppath, 1) div 26;
            count_a = o_controller.newgrid.path_cost;
        }
        
        if (search_cell)
        {
            scr_target_near_cell_search(pfx, pfy);
            var second_path = pathfind_script(o_controller.cleangrid, temppath_b, x, y, (path_find_search_cell_x * 26) + 13, (path_find_search_cell_y * 26) + 13, true);
            var count_b = o_controller.newgrid.path_cost;
            
            if (second_path)
            {
                var pre_last_index = count_b - 2;
                var last_x = path_get_point_x(temppath_b, pre_last_index) div 26;
                var last_y = path_get_point_y(temppath_b, pre_last_index) div 26;
                
                if (max(abs(target.grid_x - last_x), abs(target.grid_y - last_y)) == 1)
                    path_delete_point(temppath_b, count_b - 1);
                
                if (count_a > 0 && count_b > 0)
                {
                    if (count_b < count_a)
                    {
                        astar_x = path_get_point_x(temppath_b, 1) div 26;
                        astar_y = path_get_point_y(temppath_b, 1) div 26;
                    }
                }
                else if (count_a == 0 && count_b > 0)
                {
                    astar_x = path_get_point_x(temppath_b, 1) div 26;
                    astar_y = path_get_point_y(temppath_b, 1) div 26;
                }
            }
        }
        
        if (_broken_extra_validate)
        {
            with (o_runic_boulder)
                scr_collision_add(o_controller.newgrid, x div 26, y div 26, 2 + (scr_tile_distance(id, other.id) * 2), false);
            
            with (o_stone_spikes_instance)
                scr_collision_add(o_controller.newgrid, x div 26, y div 26, 2, false);
            
            _path_result = pathfind_script(o_controller.cleangrid, temppath, x, y, pfx, pfy, true);
            
            if (_path_result)
            {
                _broken_extra_x = path_get_point_x(temppath, 1) div 26;
                _broken_extra_y = path_get_point_y(temppath, 1) div 26;
            }
        }
        
        if (!_path_result)
        {
            var _cleangrid = o_controller.cleangrid;
            
            with (o_abstract_stuff)
            {
                var _stuff_placelist = placelist;
                var _stuff_count = array_length(_stuff_placelist);
                stuff_collision_prev = array_create(_stuff_count div 2);
                stuff_collision_rewrite = array_create(_stuff_count div 2);
                
                for (var k = 0; k < _stuff_count; k += 2)
                {
                    var _stuff_check_x = grid_x + _stuff_placelist[k];
                    var _stuff_check_y = grid_y + _stuff_placelist[k + 1];
                    
                    if (astar_temp_spatial_hash_get(_cleangrid, _stuff_check_x, _stuff_check_y, "stuck"))
                    {
                        stuff_collision_rewrite[k div 2] = false;
                    }
                    else
                    {
                        stuff_collision_rewrite[k div 2] = true;
                        stuff_collision_prev[k div 2] = astar_get_weight(_cleangrid, _stuff_check_x, _stuff_check_y);
                        astar_add_cell(_cleangrid, _stuff_check_x, _stuff_check_y, 2, false);
                        astar_temp_spatial_hash_set(_cleangrid, _stuff_check_x, _stuff_check_y, "stuck");
                    }
                }
            }
            
            _path_result = pathfind_script(o_controller.cleangrid, temppath, x, y, pfx, pfy, true);
            astar_x = path_get_point_x(temppath, 1) div 26;
            astar_y = path_get_point_y(temppath, 1) div 26;
            
            with (o_abstract_stuff)
            {
                var _stuff_placelist = placelist;
                var _stuff_count = array_length(_stuff_placelist);
                
                for (var k = 0; k < _stuff_count; k += 2)
                {
                    if (!stuff_collision_rewrite[k div 2])
                        continue;
                    
                    astar_add_cell(_cleangrid, grid_x + _stuff_placelist[k], grid_y + _stuff_placelist[k + 1], stuff_collision_prev[k div 2], false);
                }
            }
        }
        
        scr_pathfind_enemy_end();
    }
    
    var d = 9999999;
    var _range_clamp = true;
    
    if (is_target_exists)
    {
        if (scr_tile_distance(id, _target) <= VSN && ds_grid_get_ext(global.__light_grid, _target.x div 26, _target.y div 26, 0))
            _range_clamp = false;
    }
    
    if (_range_clamp)
    {
        var _range_ratio = _range / range_max;
        range_max = min(currentVSN, range_max);
        _range = range_max * _range_ratio;
    }
    
    var _can_attack = true;
    var stay_attack = false;
    
    if (keep_distance)
    {
        d = scr_tile_distance_xy_math((grid_x + 0.5) * 26, (grid_y + 0.5) * 26, (target.grid_x + 0.5) * 26, (target.grid_y + 0.5) * 26, false);
        stay_attack = scr_enemy_vision_check(target, id, true) && (d > _range && d <= range_max);
        
        if (!stay_attack)
        {
            if (range_stay_time > 0)
            {
                range_stay_time--;
            }
            else if (scr_tile_distance_math(id, target) < range_max)
            {
                if (choose(true, false))
                    stay_attack = true;
            }
            else
            {
                stay_attack = false;
            }
        }
        
        if (stay_attack)
            stay_attack = _can_attack_from_FOV;
        
        _can_attack = stay_attack;
    }
    
    tileArray = array_create(0);
    var cell_value_max = -1000;
    var ranger_distance = 0;
    var is_cell_wall = false;
    var _pos_grid = -4;
    var _to_target_x = -4;
    var _to_target_y = -4;
    
    if (is_target_exists)
    {
        var _to_target_dir = point_direction(grid_x, grid_y, target.x div 26, target.y div 26);
        _to_target_x = dcos(_to_target_dir);
        _to_target_y = -dsin(_to_target_dir);
        _to_target_x = round(_to_target_x);
        _to_target_y = round(_to_target_y);
    }
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var _x = grid_x + i;
            var _y = grid_y + j;
            var cell_value = 0;
            
            with (o_controller)
                _pos_grid = ds_grid_get_ext(posgrid, _x, _y, -4);
            
            if (is_ranger && state == "attack")
            {
                if (scr_is_ground(_x * 26, _y * 26) <= 0)
                    cell_value -= 20;
            }
            
            is_cell_wall = astar_get_cell(o_controller.newgrid, _x, _y) == -1;
            
            if (is_pf && astar_x != -4)
            {
                var _escape_from_aoe_validate = true;
                
                if (escape_from_aoe)
                    _escape_from_aoe_validate = distance_to_target > 1;
                
                if ((_x == astar_x && _y == astar_y) && _escape_from_aoe_validate)
                    cell_value += astar_factor;
            }
            
            if (is_target_exists && !is_cell_wall && _is_target_unit)
            {
                if (keep_distance && !_can_attack)
                {
                    var cell_to_target_distance = scr_tile_distance_xy_math(_x, _y, target.grid_x, target.grid_y, true);
                    var _grid_x_prev = grid_x;
                    var _grid_y_prev = grid_y;
                    grid_x = _x;
                    grid_y = _y;
                    
                    if (!_stay_force && cell_to_target_distance <= range_max && cell_to_target_distance > ranger_distance && scr_enemy_vision_check(target, id, true))
                    {
                        ranger_distance = cell_to_target_distance;
                        cell_value += (ranger_distance * 3);
                    }
                    
                    grid_x = _grid_x_prev;
                    grid_y = _grid_y_prev;
                }
                
                if (keep_distance)
                {
                    if (i == 0 && j == 0 && (stay_attack || _stay_force))
                    {
                        if (_is_target_unit)
                            cell_value += 6;
                    }
                }
            }
            
            if (is_target_exists)
            {
                if (scr_tile_distance_xy(target.x, target.y, _x * 26, _y * 26) == 1 && !is_cell_wall && _is_target_unit && !keep_distance && scr_grid_next_validate(grid_x, grid_y, _x, _y) && !scr_enemy_next_tile_mark_get(_x, _y, keep_distance, false))
                {
                    var _poly_cell_validate = true;
                    
                    if (is_poly_cell)
                        _poly_cell_validate = scr_enemy_poly_cell_astar_check(_x, _y);
                    
                    if (_poly_cell_validate)
                    {
                        cell_value += 20;
                        
                        if (_x == grid_x && _y == grid_y)
                            cell_value += 20;
                    }
                }
            }
            
            var _broken_validate = true;
            
            if (object_index == o_ancientTroll && (state == "attack" || state == "move_to_start"))
                _broken_validate = false;
            
            if (_broken_validate)
            {
                if (instance_is(_pos_grid, 5473))
                {
                    if (_pos_grid.HP < (DMG * 1.5))
                    {
                        cell_value += 40;
                    }
                    else
                    {
                        cell_value += 1;
                        
                        if (_to_target_x != -4 && (_to_target_x == i && _to_target_y == j))
                            cell_value += 1;
                    }
                    
                    if (_broken_extra_x != -4 && (_broken_extra_x == _x && _broken_extra_y == _y))
                        cell_value += 40;
                }
                
                if (instance_is(_pos_grid, 9479))
                {
                    if (_pos_grid.HP < (DMG * 1.5))
                    {
                        cell_value += 40;
                    }
                    else
                    {
                        cell_value += 1;
                        
                        if (_to_target_x != -4 && (_to_target_x == i && _to_target_y == j))
                            cell_value += 1;
                    }
                    
                    if (_broken_extra_x != -4 && (_broken_extra_x == i && _broken_extra_y == j))
                        cell_value += 40;
                }
                
                with (scr_posgrid_around_search(_x, _y, global.__pf_nearest_array))
                    cell_value += -40;
            }
            
            if (cell_value > cell_value_max)
            {
                cell_value_max = cell_value;
                cx = _x;
                cy = _y;
            }
            
            var _tile_array_vsn = max(1, VSN);
            var _tile_array_x = max(0, i + VSN);
            var _tile_array_y = max(0, j + VSN);
            tileArray[_tile_array_x][_tile_array_y] = cell_value;
            moore_cells[1 + i][1 + j] = cell_value;
        }
    }
    
    var _xx = (cx * 26) + 13;
    var _yy = (cy * 26) + 13;
    
    if (!is_undead)
        scr_trap_tile_unmark();
    
    if (_is_flee)
        scr_enemy_flee_unmark();
    
    if (_is_player_cell_clear_force)
        scr_selfcell_swap(1);
    
    if (is_poly_cell)
        scr_enemy_poly_cell_fill(x div 26, y div 26);
    else
        scr_selfcell_swap(1, id);
    
    scr_enemy_doors_unmark();
    astar_temp_spatial_hash_clear(o_controller.cleangrid);
    var is_next_tile_mark = scr_enemy_next_tile_mark_get(cx, cy, keep_distance, false);
    var next_tile_mark_validate = false;
    
    if (!pathfind_undead)
        next_tile_mark_validate = !on_mark_tile && is_next_tile_mark;
    
    var _is_AOE_escape_stay = false;
    
    if (escape_from_aoe)
    {
        var _current_mark = scr_tile_mark_get_instance(grid_x, grid_y);
        var _next_mark = scr_tile_mark_get_instance(cx, cy);
        
        if (instance_exists(_current_mark) && instance_exists(_next_mark))
        {
            var _next_prev_tile = _next_mark.prev_tile_mark;
            var _next_prev_exists = instance_exists(_next_prev_tile);
            var _next_prev_validate = true;
            
            if (_next_prev_exists)
                _next_prev_validate = !object_is_ancestor(_next_prev_tile.object_index, c_skill_aura_smoke);
            
            if (object_is_ancestor(_current_mark.object_index, c_skill_aura_smoke) && !object_is_ancestor(_next_mark.object_index, c_skill_aura_smoke) && _next_prev_validate)
                _is_AOE_escape_stay = true;
        }
    }
    
    var _stop_2_step_abuse = false;
    var _check_x = grid_x;
    var _check_y = grid_y;
    var _id = id;
    
    if (is_ranger && is_player(target))
    {
        _id = id;
        
        with (o_player_observer)
        {
            if (player_move_value >= 5)
            {
                _stop_2_step_abuse = true;
                _xx = x;
                _yy = y;
                
                if (scr_check_neighbor_cell_as_ambush(_check_x + 1, _check_y, _id.target))
                    _xx = x + 26;
                else if (scr_check_neighbor_cell_as_ambush(_check_x - 1, _check_y, _id.target))
                    _xx = x - 26;
                else if (scr_check_neighbor_cell_as_ambush(_check_x, _check_y + 1, _id.target))
                    _yy = x + 26;
                else if (scr_check_neighbor_cell_as_ambush(_check_x, _check_y - 1, _id.target))
                    _yy = y - 26;
            }
        }
    }
    
    var _is_ranger_fix = false;
    
    if (_target_visible && is_ranger && is_target_exists && instance_is(_target, 3804) && d < range_max)
    {
        var _target_x = _target.x;
        var _target_y = _target.y;
        var _x1 = x;
        var _y1 = y;
        var _x2 = _xx;
        var _y2 = _yy;
        var _distance1 = scr_tile_distance_xy(_x1, _y1, _target_x, _target_y);
        var _distance2 = scr_tile_distance_xy(_x2, _y2, _target_x, _target_y);
        
        if (_distance2 < _distance1)
            _is_ranger_fix = true;
    }
    
    if (object_index == o_npc_guard_brynn_arbalester || next_tile_mark_validate || _is_AOE_escape_stay || _is_ranger_fix)
        return [x, y];
    else
        return [_xx, _yy];
}

function scr_enemy_AOE_escape_data_init()
{
    AOE_escape_data = 
    {
        near_distance: 0,
        optimal_distance: 0,
        is_target_exists: false,
        keep_distance: false,
        range: 0,
        range_max: 0,
        escape: 
        {
            x: 0,
            y: 0
        },
        sub_escape: 
        {
            x: 0,
            y: 0
        },
        scan_continue: false
    };
}

function scr_enemy_AOE_escape_scan(arg0)
{
    if (live_call(arg0))
        return global.live_result;
    
    var _count = array_length(arg0);
    var _grid = o_controller.newgrid;
    var _mark_grid = o_controller.markgrid;
    
    for (var i = 0; i < _count; i++)
    {
        var _x = grid_x + arg0[i][0];
        var _y = grid_y + arg0[i][1];
        
        if (astar_get_cell(_grid, _x, _y) == -1)
            continue;
        
        var _is_continue = false;
        
        with (scr_tile_mark_get_instance(_x, _y))
        {
            if (object_is_ancestor(object_index, c_skill_aura_smoke))
            {
                if (is_activate)
                    _is_continue = true;
            }
            else
            {
                _is_continue = true;
            }
        }
        
        if (_is_continue)
            continue;
        
        var dist = scr_manhattan_distance(_x, _y, grid_x, grid_y);
        
        if (dist < AOE_escape_data.near_distance)
        {
            AOE_escape_data.near_distance = dist;
            AOE_escape_data.sub_escape.x = _x;
            AOE_escape_data.sub_escape.y = _y;
        }
        
        if (AOE_escape_data.is_target_exists && dist < AOE_escape_data.optimal_distance)
        {
            var cd = scr_chebyshev_distance(_x, _y, target.grid_x, target.grid_y);
            var for_keep_distance = true;
            
            if (AOE_escape_data.keep_distance)
                for_keep_distance = !scr_projectile_have_barriers(grid_x * 26, grid_y * 26, target.grid_x * 26, target.grid_y * 26);
            
            if ((cd >= AOE_escape_data.range && cd <= AOE_escape_data.range_max) || for_keep_distance)
            {
                AOE_escape_data.optimal_distance = dist;
                AOE_escape_data.escape.x = _x;
                AOE_escape_data.escape.y = _y;
            }
        }
    }
    
    if (AOE_escape_data.escape.x == -1)
        AOE_escape_data.scan_continue = true;
    else
        AOE_escape_data.scan_continue = false;
}

function scr_check_neighbor_cell_as_ambush(arg0, arg1, arg2)
{
    if (live_call(arg0, arg1, arg2))
        return global.live_result;
    
    var result = scr_point_visibility(arg0, arg1, arg2.x div 26, arg2.y div 26, true);
    return result;
}
