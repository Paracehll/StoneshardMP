scr_actionsLogItem("playerDropItems", [scr_actionsLogGetName(5376)], scr_actionsLogGetItemColorTag(scr_loot_color(id)), scr_loot_name(id));
scr_item_select(false);

if (instance_exists(o_player))
    loot_object = scr_money_out(stack, o_player.x, o_player.y, coin_object);

with (loot_object)
{
    data = __dsDebuggerMapDestroy(data);
    data = ds_map_clone(other.data);
    Material = other.Material;
    is_new = false;
    is_throw = other.is_throw;
    event_user(1);
    other.loot_object = id;
}

scr_item_destroy();

if (!forced_drop)
    scr_allturn();
