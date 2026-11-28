event_inherited();

if (!is_new && ds_map_find_value(data, "Name") == "N/A")
{
    scr_roll_potion();
    name = ds_map_find_value(data, "Name");
}
