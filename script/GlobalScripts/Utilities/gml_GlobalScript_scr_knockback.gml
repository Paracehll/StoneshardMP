function scr_knockback(arg0)
{
    if (variable_global_exists("__smh_scr_knockback"))
    {
        if (global.__smh_scr_knockback)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_knockback", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg0 == undefined)
        arg0 = -4;
    
    var _is_knockback = false;
    
    if (instance_exists(target) && target != -4)
    {
        var _knockback_obj = id;
        var _target_x = target.x div 26;
        var _target_y = target.y div 26;
        var _point_x = target.x;
        var _point_y = target.y;
        
        if (arg0 == -4)
            arg0 = scr_side_point_target(owner.x div 26, owner.y div 26, _target_x, _target_y);
        
        if (arg0[0] == 0 && arg0[1] == 0)
            arg0 = scr_side_point_target(owner.xstart div 26, owner.ystart div 26, _target_x, _target_y);
        
        var _is_reverse = is_reverse;
        
        with (target)
        {
            if (is_enemy)
            {
                if (!_is_reverse)
                {
                    arg0[0] = arg0[0] * -1;
                    arg0[1] = arg0[1] * -1;
                }
                
                var _dist = 1;
                var _prev_x = xx;
                var _prev_y = yy;
                var _cell_is_lock = false;
                var _is_enemy = false;
                var inst = -4;
                
                repeat (other.distance)
                {
                    _point_x = xx + (arg0[0] * _dist);
                    _point_y = yy + (arg0[1] * _dist);
                    inst = scr_tile_get_instance(_point_x, _point_y, 0, 0);
                    
                    if (instance_exists(inst) && object_is_ancestor(inst.object_index, o_enemy) && inst != id)
                        _is_enemy = true;
                    
                    _cell_is_lock = scr_pat_prototype(_point_x, _point_y, 0, 0) && inst != id;
                    
                    if (!_cell_is_lock)
                        _cell_is_lock = !scr_grid_next_validate(_prev_x div 26, _prev_y div 26, _point_x div 26, _point_y div 26, true);
                    
                    if (_cell_is_lock || _is_enemy)
                        break;
                    
                    _prev_x = _point_x;
                    _prev_y = _point_y;
                    _dist++;
                }
                
                var _can_move = !_cell_is_lock && !_is_enemy;
                
                if (_can_move)
                {
                    scr_collision_clear(o_controller.newgrid, xx / 26, yy / 26);
                    scr_change_coordinat(_point_x, _point_y);
                    _is_knockback = true;
                    scr_effect_create(6189, 1, id, other.owner);
                    scr_skill_call_buff(9439);
                    
                    if (scr_actionsLogVisible(id))
                    {
                        if (_is_reverse)
                            scr_actionsLog("pull", [scr_actionsLogGetName(id)]);
                        else
                            scr_actionsLog("knockback", [scr_actionsLogGetName(id)]);
                    }
                }
                else
                {
                    _is_knockback = true;
                    
                    if (_dist != 1)
                    {
                        scr_collision_clear(o_controller.newgrid, xx / 26, yy / 26);
                        scr_change_coordinat(_prev_x, _prev_y);
                        scr_effect_create(6189, 1, id, other.owner);
                    }
                    
                    var _objectName = scr_actionsLogGetName(inst);
                    var _targetName = scr_actionsLogGetName(id);
                    var _objectDamage = 0;
                    var _targetDamage = 0;
                    var _can_stun = true;
                    
                    if (inst)
                    {
                        if (scr_can_be_broken(inst))
                        {
                            with (_knockback_obj)
                            {
                                Blunt_Damage = min(target.max_hp * 0.1, 25);
                                
                                with (inst)
                                    last_attacker = other.owner;
                                
                                _objectDamage = scr_damage_with_calc(inst, false);
                                
                                if (scr_actionsLogVisible(target))
                                {
                                    if (_objectDamage > 0)
                                    {
                                        if (instance_is(inst, 3804))
                                            scr_actionsLog("knockbackCollide", [_objectName, _targetName, scr_colorTextStringColorTagApply(_objectDamage, "~w~"), scr_actionsLogGetTargetBodypart(inst)]);
                                        else
                                            scr_actionsLog("knockbackCollideObject", [_objectName, _targetName, scr_colorTextStringColorTagApply(_objectDamage, "~w~")]);
                                    }
                                    else
                                    {
                                        scr_actionsLog("knockbackCollideNoDamage", [_objectName, _targetName]);
                                    }
                                }
                                
                                Blunt_Damage = min(inst.max_hp * 0.1, 25);
                                _targetDamage = scr_damage_with_calc(target, false, 0, inst);
                                
                                if (scr_actionsLogVisible(target))
                                {
                                    if (_targetDamage > 0)
                                        scr_actionsLog("knockbackDamageObject", [_targetName, _objectName, scr_colorTextStringColorTagApply(_targetDamage, "~w~"), scr_actionsLogGetTargetBodypart(target)]);
                                    else
                                        scr_actionsLog("knockbackNoDamageObject", [_targetName, _objectName]);
                                }
                            }
                        }
                        else if (inst.object_index != o_tile_transition && inst.object_index != o_attacked_target)
                        {
                            with (_knockback_obj)
                            {
                                Blunt_Damage = min(target.max_hp * 0.1, 25);
                                _targetDamage = scr_damage_with_calc(target, false);
                                
                                if (scr_actionsLogVisible(target))
                                {
                                    if (instance_is(inst, 3804) || instance_is(inst, 5285))
                                    {
                                        if (_targetDamage > 0)
                                            scr_actionsLog("knockbackDamageObject", [_targetName, _objectName, scr_colorTextStringColorTagApply(_targetDamage, "~w~"), scr_actionsLogGetTargetBodypart(target)]);
                                        else
                                            scr_actionsLog("knockbackNoDamage", [_targetName]);
                                    }
                                    else if (_targetDamage > 0)
                                    {
                                        scr_actionsLog("knockbackDamage", [_targetName, _objectName, scr_colorTextStringColorTagApply(_targetDamage, "~w~"), scr_actionsLogGetTargetBodypart(target)]);
                                    }
                                    else
                                    {
                                        scr_actionsLog("knockbackNoDamage", [_targetName]);
                                    }
                                }
                            }
                        }
                        else
                        {
                            if (scr_actionsLogVisible(id))
                            {
                                if (_is_reverse)
                                    scr_actionsLog("pull", [scr_actionsLogGetName(id)]);
                                else
                                    scr_actionsLog("knockback", [scr_actionsLogGetName(id)]);
                            }
                            
                            _can_stun = false;
                        }
                    }
                    else
                    {
                        var _mark = scr_tile_mark_get_instance(_point_x div 26, _point_y div 26);
                        
                        if (_mark && instance_exists(_mark))
                        {
                            if (_mark.object_index != o_ball_lightning)
                                _mark = -4;
                        }
                        else
                        {
                            _mark = -4;
                        }
                        
                        with (_knockback_obj)
                        {
                            if (!_mark)
                                Blunt_Damage = min(target.max_hp * 0.1, 25);
                            else
                                Shock_Damage = _mark.Shock_Damage * 2.25;
                            
                            _targetDamage = scr_damage_with_calc(target, false);
                            
                            if (scr_actionsLogVisible(target))
                            {
                                if (_targetDamage > 0)
                                    scr_actionsLog("knockbackDamage", [_targetName, scr_colorTextStringColorTagApply(_targetDamage, "~w~"), scr_actionsLogGetTargetBodypart(target)]);
                                else
                                    scr_actionsLog("knockbackNoDamage", [_targetName]);
                            }
                        }
                    }
                    
                    if (_can_stun && scr_chance_value(100 - Stun_Resistance))
                        scr_effect_create(5920, 2, id, id);
                }
            }
            
            isGround = scr_is_ground_unit(x, y);
        }
    }
    
    return _is_knockback;
}
