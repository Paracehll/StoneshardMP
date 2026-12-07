event_inherited();

if (stashList != -4)
    scr_save_item(stashList, id, instance_exists(o_trade_inventory) || instance_exists(o_stash_inventory_right), true);
