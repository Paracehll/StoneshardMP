function scr_inventory_add_weapon(arg0, arg1 = -4, arg2 = true, arg3 = true, arg4 = true, arg5 = -4)
{
    var _checkSpecialPool = arg1 == UnknownEnum.Value_6;
    
    if (_checkSpecialPool && ds_list_find_index(scr_atr("specialItemsPool"), arg0) != -1)
        return -4;
    
    if (!__is_undefined(arg0) && scr_inventory_check_weapon_number(arg0))
    {
        with (scr_guiCreateInteractive(global.guiBaseContainerVisible, 4769))
        {
            owner = other.id;
            scr_inventory_get_weapon_number(arg0);
            
            if (arg1 != -4)
                determined_quality = arg1;
            
            is_new = arg4;
            event_user(0);
            
            if (arg5 != -4)
                ds_map_replace(data, "identified", arg5);
            
            if (arg2)
                event_perform(ev_alarm, 0);
            
            if (_checkSpecialPool)
            {
                ds_list_add(scr_atr("specialItemsPool"), arg0);
                
                if (ds_map_find_value(data, "tags") != "special exc")
                {
                    scr_characterStatsUpdateAdd("lootedUniques", 1);
                    achivmentCounter(5, "That_Belongs_In_A_Museum");
                }
            }
            
            if (slotDestroyed)
                return -4;
            
            if (arg3)
            {
                if (!scr_inventory_add(owner))
                {
                    if (owner.object_index != o_trade_inventory)
                    {
                        forced_drop = true;
                        event_user(15);
                        return -4;
                    }
                    else if (owner.object_index == o_trade_inventory)
                    {
                        scr_inventory_container_cells_add(owner, scr_inventory_get_container_by_index(owner, 0), 5, true);
                        scr_inventory_add(owner, id);
                    }
                }
            }
            
            return id;
        }
    }
    
    return -4;
}

enum UnknownEnum
{
    Value_6 = 6
}
