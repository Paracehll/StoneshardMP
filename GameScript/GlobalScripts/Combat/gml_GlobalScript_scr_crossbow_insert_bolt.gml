function scr_crossbow_insert_bolt(arg0 = true, arg1 = false, arg2 = true)
{
    var _crossbow = -4;
    
    with (o_weapon_slot_parent)
    {
        var _children = children;
        
        if (arg1)
            _children = deactivated_children;
        
        with (_children)
        {
            if (haveAmmunitionSlot && isCrossbow)
            {
                var _bolt = scr_inv_atr("bolt");
                
                if (_bolt == "" || __is_undefined(_bolt))
                    _crossbow = id;
            }
        }
    }
    
    if (!_crossbow)
        return -4;
    
    scr_noise_produce(scr_noise_crossbow_reload(), o_player.grid_x, o_player.grid_y);
    var _is_insert = false;
    
    with (o_inv_ammunition_parent)
    {
        if (equipped || (arg1 && is_deactivated))
        {
            if (stack > 0)
            {
                stack--;
                
                with (_crossbow)
                    scr_inv_atr_set("bolt", object_get_name(other.object_index));
                
                _is_insert = true;
                break;
            }
        }
    }
    
    if (!_is_insert)
    {
        with (o_inv_ammunition_parent)
        {
            if (owner.object_index == o_container_quiver)
            {
                if (stack > 0)
                {
                    stack--;
                    
                    with (_crossbow)
                        scr_inv_atr_set("bolt", object_get_name(other.object_index));
                    
                    _is_insert = true;
                    break;
                }
            }
        }
    }
    
    if (!_is_insert)
    {
        with (o_inv_quiver_parent)
        {
            if (equipped || (arg1 && is_deactivated))
            {
                var _loot_list = ds_map_find_value(data, "lootList");
                
                if (ds_list_size(_loot_list))
                {
                    _is_insert = true;
                    var _item = ds_list_find_value(_loot_list, 0);
                    ds_list_set_post(_item, 6, ds_list_find_value(_item, 6) - 1);
                    
                    with (_crossbow)
                        scr_inv_atr_set("bolt", ds_list_find_value(_item, 0));
                    
                    if (ds_list_find_value(_item, 6) == 0)
                    {
                        ds_list_delete(_loot_list, 0);
                        _item = __dsDebuggerListDestroy(_item);
                        scr_sort_item_in_container(_loot_list);
                    }
                }
            }
        }
    }
    
    if (_is_insert)
    {
        with (o_player)
        {
            scr_guiAnimation(96, 1, 1, false);
            scr_actionsLog("crossbowReload", [scr_actionsLogGetName(id)]);
            scr_audio_play_at(choose(1329, 1330, 1331));
        }
        
        if (arg0)
            scr_allturn();
        
        if (arg2)
            scr_atr_calc(5376);
    }
}
