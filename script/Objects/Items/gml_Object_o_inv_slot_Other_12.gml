empty = false;
scr_inventory_weapon_get_params();

if (!is_new)
{
    identified = ds_map_find_value(data, "identified");
    i_index_shift = ds_map_find_value_ext(data, "index_shift", 0);
}

i_index = image_index;
event_user(1);
