function scr_can_replace_item(arg0, arg1, arg2)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return false;
    
    if (!arg2)
    {
        if (arg0.is_open && object_is_ancestor(arg1.owner.object_index, o_container_backpack_parent))
            return false;
        
        if (scr_item_can_add_to_container(arg1.owner, arg0))
            return true;
    }
    else
    {
        if (arg0.is_open && object_is_ancestor(arg1.object_index, o_container_backpack_parent))
            return false;
        
        var _cellContainersArray = scr_inventory_get_containers(arg1, arg0);
        
        if (array_length(_cellContainersArray) > 0 && scr_item_can_add_to_container(arg1, arg0))
            return true;
    }
    
    return false;
}

function scr_backpack_is_empty(arg0 = other.id, arg1 = id)
{
    if (arg0.object_index == o_inv_scrollcase || arg1.object_index == o_container_scrollcase)
        return true;
    
    if (object_is_ancestor(arg0.object_index, o_inv_backpack_parent) && (((arg1 == o_inventory.id || (instance_exists(o_craftingConsumsMenu) && arg1 == o_craftingConsumsMenu.id)) && (!ds_list_empty(ds_map_find_value(arg0.data, "lootList")) || arg0.is_open)) || object_is_ancestor(arg1.object_index, o_container_backpack_parent)))
        return true;
    
    return true;
}
