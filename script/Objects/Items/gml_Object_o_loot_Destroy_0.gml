instance_destroy(highsign);

if (ds_exists(data, ds_type_map))
{
    if (ds_map_find_value(data, "is_quest_item"))
    {
        if (total_destroy)
            scr_steam_achivment("Handle_With_Care");
    }
}
