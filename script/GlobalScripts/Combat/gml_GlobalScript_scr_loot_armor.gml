function scr_loot_armor()
{
    return ds_list_find_value(global.armor_slot, irandom(ds_list_size(global.weapons_slot) - 1));
}

function scr_is_armor_slot(arg0)
{
    return arg0 == "armor" || arg0 == "jewelry" || arg0 == "Ring" || arg0 == "Amulet" || ds_list_find_index(global.armor_slot, arg0) >= 0;
}
