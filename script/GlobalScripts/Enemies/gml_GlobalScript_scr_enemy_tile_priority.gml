function scr_enemy_tile_priority(arg0, arg1, arg2, arg3 = false, arg4 = true)
{
    var _priority = 0;
    
    if (!arg3)
    {
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
    }
    
    var _width = -1;
    var _height = -1;
    var _newgrid = -4;
    
    with (o_controller)
    {
        _width = ds_grid_width(markgrid);
        _height = ds_grid_height(markgrid);
        _newgrid = newgrid;
    }
    
    if (arg1 < 0 || arg2 < 0 || arg1 >= _width || arg2 >= _height || _newgrid == -4)
        return _priority;
    
    with (arg0)
    {
        var _faction = faction_key;
        var _subfaction = subfaction_key;
        var _mark = scr_tile_mark_get_instance(arg1, arg2);
        
        if (instance_exists(_mark))
        {
            var _mark_object_index = _mark.object_index;
            
            if (instance_exists(_mark))
            {
                if (isUndead)
                    return 0;
                
                if (_mark.object_index == o_runic_boulder)
                    return 0;
                
                if (is_flying)
                {
                    if (object_is_ancestor(_mark.object_index, c_skill_aura_smoke))
                        return -_mark.tile_grid_weight;
                    
                    return 0;
                }
                
                if (object_is_ancestor(_mark.object_index, o_trap))
                {
                    if (arg4)
                    {
                        if (state == "attack" && scr_tile_in_placelist(_mark, grid_x, grid_y, true))
                            return 0;
                        
                        var _is_visible = ds_list_find_index(trap_found_list, _mark);
                        var _faction_check = faction_key == _faction;
                        
                        if (!_is_visible || _mark.is_disarm)
                            return 0;
                        
                        if (is_keep_distance)
                        {
                            return -100;
                        }
                        else
                        {
                            if (!_faction_check && canDisarm)
                                return 0;
                            
                            return -100;
                        }
                    }
                }
                else if (faction_key == "Vampire" && (_mark_object_index == 5423 || _mark_object_index == 3365 || _mark_object_index == 9609))
                {
                    return 0;
                }
                
                if (_mark.tile_grid_weight != 2)
                    _priority = -_mark.tile_grid_weight;
            }
        }
    }
    
    return _priority;
}
