event_inherited();

with (target)
{
    ds_map_replace(other.data, "VSN_Bonus", -10);
    ds_map_add(other.data, "Received_XP", -20);
    ds_map_add(other.data, "FMB", 15);
    ds_map_add(other.data, "Morale_Change", -0.15);
}
