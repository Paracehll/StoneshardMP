if (ds_map_find_value(data, "is_fire") == true)
{
    scr_torch_loot_light_active_update(true);
    global.__light_actualize = true;
}
