event_inherited();

if (!(ds_map_find_value(data, "is_fire") == true))
{
    if (!ds_map_find_value(data, "turn"))
    {
        ds_map_set(data, "turn", 3);
        charge = min(max_charge, charge + 1);
        ds_map_replace(data, "charge", charge);
    }
    else
    {
        ds_map_set_post(data, "turn", ds_map_find_value(data, "turn") - 1);
    }
}
