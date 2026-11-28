function scr_loot_weapon()
{
    return ds_list_find_value(global.weapons_slot, irandom(ds_list_size(global.weapons_slot) - 1));
}

function scr_is_weapon_slot(arg0)
{
    return arg0 == "weapon" || ds_list_find_index(global.weapons_slot, arg0) >= 0;
}
