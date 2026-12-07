with (scr_inventory_add_item(1403, 4748, -4, true))
    scr_actionsLogItem("playerPickupItems", [scr_actionsLogGetName(5376)], scr_actionsLogGetItemColorTag(scr_loot_color(id)), scr_loot_name(id));

create_corpse = false;
instance_destroy();
scr_allturn();
