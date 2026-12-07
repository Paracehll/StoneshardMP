if (pickupObjectIndex != -4)
{
    pickupID = scr_inventory_add_item(pickupObjectIndex, 4748);
    
    if (pickupID != -4)
    {
        with (pickupID)
            scr_actionsLogItem("playerPickupItems", [scr_actionsLogGetName(5376)], scr_actionsLogGetItemColorTag(scr_loot_color(id)), scr_loot_name(id));
    }
}
