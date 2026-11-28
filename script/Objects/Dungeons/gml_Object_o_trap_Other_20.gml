if (action == "Take_Trap")
{
    with (scr_inventory_add_item(invObject, 4748, -4, true, duration))
        scr_actionsLogItem("playerPickupItems", [scr_actionsLogGetName(5376)], scr_actionsLogGetItemColorTag(scr_loot_color(id)), scr_loot_name(id));
    
    instance_destroy();
    scr_allturn();
}
else
{
    is_disarm = false;
    faction_key = "Player";
    image_speed = -1;
    ds_grid_set(o_controller.markgrid, grid_x, grid_y, id);
    
    if (scr_isSafeLocation())
        scr_npc_disorder();
    
    scr_allturn();
}
