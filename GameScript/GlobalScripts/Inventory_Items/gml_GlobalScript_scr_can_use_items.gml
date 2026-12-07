function scr_can_use_items(arg0 = id)
{
    if (instance_exists(o_trade_inventory) && instance_exists(o_stash_inventory))
        return false;
    
    with (arg0)
    {
        if (charge == 0 || is_open)
            return false;
        
        if (object_index == o_inv_scrollcase)
        {
            if (instance_exists(o_container_parent) && owner == o_container_parent.id)
                return false;
            else
                return true;
        }
        
        if (object_is_ancestor(object_index, o_inv_backpack_parent) && !equipped)
        {
            if (instance_exists(o_container_parent) && owner == o_container_parent.id)
                return false;
            else if (!global.allow_BagInventory_With_LeftSideInv && (instance_exists(o_trade_inventory) || instance_exists(o_stash_inventory) || instance_exists(o_craftingMenu)))
                return false;
            else
                return true;
        }
        
        if (object_is_ancestor(object_index, o_inv_stick_parent))
            return false;
        
        if (object_is(object_index, 1136))
        {
            if (!scr_can_use_torch())
                return false;
        }
        
        if (instance_exists(o_controller) && o_controller.can_fight == false && skill == 6384)
            return false;
        else if (instance_exists(o_controller) && o_controller.inhouse && (skill == 7213 || skill == 1916))
            return false;
        
        if (instance_exists(o_container_parent))
        {
            if (object_is_ancestor(object_index, o_inv_consum_technical))
                return false;
            
            if (object_is_ancestor(object_index, o_inv_consum_medicine_tab))
            {
                if (instance_is(owner, 4753))
                {
                    if (!global.resolutionHigh)
                        return false;
                }
            }
            
            if (object_is(object_index, 2041))
            {
                if (object_is(owner.object_index, 4756) || (object_is(owner.object_index, 4753) && instance_is(owner.parent, 4100)))
                    return false;
            }
            
            if ((object_is_ancestor(object_index, c_inv_moneybag) || object_index == o_inv_craftkit) && (instance_is(owner, 4753) || instance_is(owner, 2464)))
                return false;
        }
        
        if (instance_exists(o_trade_inventory) || instance_exists(o_stash_inventory) || instance_exists(o_craftingMenu))
        {
            if (object_is_ancestor(object_index, o_inv_consum_technical) || object_is_ancestor(object_index, o_inv_consum_medicine_tab))
                return false;
            
            if (object_is_ancestor(object_index, c_inv_moneybag) && (instance_is(owner, 2464) || instance_is(owner, 2074)))
                return false;
            
            if (object_index == o_inv_craftkit)
                return false;
        }
    }
    
    return true;
}

function scr_can_use_torch()
{
    if (!equipped && !ds_map_find_value(data, "isAttached"))
        return false;
    
    if ((durability_change && ds_map_find_value_ext(data, "Duration", 0) <= 0) || o_player.isGround == -1 || o_Meditative_Attitude.is_activate)
        return false;
    
    return true;
}
