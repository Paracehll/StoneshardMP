function scr_throw(arg0 = other.id, arg1 = true, arg2 = -4)
{
    if (!arg0 || !instance_exists(arg0))
        return 0;
    
    if (arg1 && !is_allow_actions())
        return 0;
    
    var _is_target_visible = true;
    
    if (!variable_instance_exists(arg0, "placelist"))
    {
        _is_target_visible = !scr_projectile_have_barriers(x, y, arg0.x, arg0.y);
    }
    else
    {
        _is_target_visible = false;
        var _placelist = arg0.placelist;
        var _count = array_length(_placelist);
        
        for (var i = 0; i < _count; i += 2)
        {
            if (!scr_projectile_have_barriers(x, y, arg0.x + (_placelist[i] * 26), arg0.y + (_placelist[i + 1] * 26)))
            {
                _is_target_visible = true;
                break;
            }
        }
    }
    
    if (!_is_target_visible)
        return 0;
    
    if (arg2 == -4)
        arg2 = arg0;
    
    if (ds_list_empty(lock_attack))
    {
        is_deal_damage = false;
        scr_setside(arg0);
        var predictor = false;
        var arrow = -4;
        var _missleSprite = arrowTypeSprite;
        var _usedObject = arrowTypeUsed;
        var _lootObject = 4548;
        
        if (!is_player())
        {
            predictor = true;
            
            if (ammoCount <= 0)
            {
                scr_enemyArcherChangeToMelee();
                predictor = false;
            }
            
            ammoCount--;
            
            if (isCrossbowmanEnemy)
                crossbowIsLoaded = false;
            
            _lootObject = arrowTypeDrop;
        }
        else if (scr_is_weapon_type_shooting())
        {
            if (isCrossbowman)
            {
                var _bolt = -4;
                var _crossbow = -4;
                
                with (o_weapon_slot_parent)
                {
                    with (children)
                    {
                        if (haveAmmunitionSlot)
                        {
                            _crossbow = id;
                            _bolt = ds_map_find_value(global.missleData, scr_inv_atr("bolt"));
                            
                            if (is_array(_bolt))
                            {
                                _missleSprite = _bolt[0];
                                _usedObject = _bolt[1];
                                var _microBuff = _bolt[2];
                                _lootObject = _bolt[4];
                            }
                            else
                            {
                                _bolt = -4;
                            }
                            
                            scr_inv_atr_set("bolt", "");
                        }
                    }
                }
                
                if (_bolt == -4)
                {
                    scr_crossbow_insert_bolt();
                    return -5;
                }
                else
                {
                    predictor = true;
                }
            }
            else
            {
                with (o_inv_ammunition_parent)
                {
                    if (equipped)
                    {
                        if (stack > 0)
                        {
                            stack--;
                            scr_item_stack_build(false);
                            var _arrow = ds_map_find_value(global.missleData, object_get_name(object_index));
                            _missleSprite = _arrow[0];
                            _usedObject = _arrow[1];
                            var _microBuff = _arrow[2];
                            _lootObject = _arrow[4];
                            predictor = true;
                        }
                    }
                }
                
                with (o_inv_quiver_parent)
                {
                    if (equipped)
                    {
                        var _loot_list = ds_map_find_value(data, "lootList");
                        
                        if (ds_list_size(_loot_list))
                        {
                            var _item = ds_list_find_value(_loot_list, 0);
                            ds_list_set_post(_item, 6, ds_list_find_value(_item, 6) - 1);
                            var _arrow = ds_map_find_value(global.missleData, ds_list_find_value(_item, 0));
                            _missleSprite = _arrow[0];
                            _usedObject = _arrow[1];
                            var _microBuff = _arrow[2];
                            _lootObject = _arrow[4];
                            
                            if (ds_list_find_value(_item, 6) == 0)
                            {
                                ds_list_delete(_loot_list, 0);
                                _item = __dsDebuggerListDestroy(_item);
                                
                                if (object_is(object_index, 1560))
                                    scr_sort_sling_quiver(_loot_list, cells_x_size * 2);
                                else
                                    scr_sort_item_in_container(_loot_list);
                                
                                update_ammo_order();
                            }
                            
                            predictor = true;
                        }
                    }
                }
                
                if (!predictor)
                    return -5;
            }
        }
        
        if (predictor)
        {
            diss += 100;
            
            if (arg0.object_index == o_attacked_target && (!instance_exists(arg2) || arg2.object_index != o_attacked_target))
            {
                if (visible)
                    scr_actionsLog("shotMiss", [scr_actionsLogGetName(id), scr_actionsLogGetName(arg2)]);
            }
            
            var _k = scr_passive_skill_is_open(6496) ? 1 : 2;
            RngPen = _k * (scr_tile_distance(id, arg0) - range);
            
            with (instance_create_depth(x, y - 6.5, 0, o_arrow))
            {
                sprite_index = _missleSprite;
                used_object_index = _usedObject;
                loot_object = _lootObject;
                target = arg0;
                scr_rest_disable(target);
                owner = other.id;
                event_perform(ev_alarm, 0);
                alarm[0] = -1;
                arrow = id;
                scr_skill_call_passive(6502, owner, target);
                isSlingAmmo = object_is(loot_object, 66);
                
                if (!isSlingAmmo)
                    scr_audio_play_at(choose(1326, 1327));
                else
                    scr_audio_play_at(choose(194, 2395, 2467, 2434));
            }
            
            if (is_player())
            {
                scr_characterStatsUpdateAdd("attacks", 1);
                scr_noise_attack_check(id, arg0, grid_x, grid_y);
                scr_hint_ranged();
            }
        }
        
        return arrow;
    }
    
    return -4;
}
