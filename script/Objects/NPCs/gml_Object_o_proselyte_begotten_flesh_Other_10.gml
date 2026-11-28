event_inherited();
ds_map_set_post(data, "turn_to_destroy", ds_map_find_value(data, "turn_to_destroy") - 1);

if (ds_map_find_value(data, "turn_to_destroy") <= 0)
{
    HP = 0;
    create_unit = true;
    can_drop_loot = false;
}
