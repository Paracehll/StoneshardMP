scr_allturn();
scr_inventory_add_item(5138, 4748);
scr_actionsLog("lootBoarHead", [scr_actionsLogGetName(5376)]);
scr_globaltile_set("boarIsCaptured", true);
instance_destroy();
