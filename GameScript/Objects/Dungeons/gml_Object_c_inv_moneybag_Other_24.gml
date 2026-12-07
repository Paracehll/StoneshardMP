container_id = -4;

if (!is_open && !object_is_ancestor(owner.object_index, o_stash_inventory) && owner.object_index != o_trade_inventory)
{
    var list = ds_map_find_value(data, "lootList");
    
    if (object_is_ancestor(object_index, o_inv_quiver_parent) || object_is_ancestor(object_index, o_loot_quiver_parent))
        container_id = scr_loadContainerContent(list, container_type, [shift_x, cells_x_size, container_sprite, contentType, button_shift]);
    else
        container_id = scr_loadContainerContent(list, container_type);
    
    is_open = true;
}
