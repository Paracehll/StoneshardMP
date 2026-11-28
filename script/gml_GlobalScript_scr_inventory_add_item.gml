function scr_inventory_add_item(arg0, arg1 = id, arg2 = -4, arg3 = true, arg4 = -4, arg5 = true, arg6 = false, arg7 = false)
{
    if (arg0 == "")
        return -4;
    
    var _idName = string_delete(object_get_name(arg0), 1, 6);
    
    if (arg6)
    {
        if (ds_list_find_index(scr_atr("specialItemsPool"), _idName) != -1)
            return -4;
    }
    else if (arg7)
    {
        if (scr_consum_check_drop_once(_idName))
            return -4;
    }
    
    with (scr_guiCreateInteractive(global.guiBaseContainerVisible, arg0))
    {
        owner = arg1.id;
        
        if (arg2 > 0)
            stack = arg2;
        
        if (arg3)
            event_perform(ev_alarm, 0);
        
        if (slotDestroyed)
            return -4;
        
        if (arg4 != -4)
            ds_map_set(data, "Duration", arg4);
        
        if (arg6)
        {
            ds_list_add(scr_atr("specialItemsPool"), _idName);
            achivmentCounter(5, "That_Belongs_In_A_Museum");
            scr_characterStatsUpdateAdd("lootedTreasures", 1);
        }
        
        if (arg5)
        {
            if (!scr_inventory_try_add())
                return -4;
        }
        
        if (can_stack)
        {
            with (o_trade_inventory)
            {
                item_check = other.id;
                event_user(2);
            }
        }
        
        return id;
    }
    
    return -4;
}

function scr_inventory_try_add()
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
            return id;
        }
    }
    else
    {
        return id;
    }
}
