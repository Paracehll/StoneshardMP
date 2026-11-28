if (is_open)
{
    ds_map_replace(data, "Savvy", 1);
    ds_map_replace(data, "Duration_Resistance", 0.25);
}
else
{
    ds_map_replace(data, "Savvy", 0);
    ds_map_replace(data, "Duration_Resistance", 0);
}

event_inherited();
