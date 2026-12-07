event_inherited();

if (is_data_exist)
{
    ds_map_replace(data, "Bodypart_Damage", 7 * stage);
    ds_map_replace(data, "CRTD", 5 * stage);
    ds_map_replace(data, "CRT", 3 * stage);
}
