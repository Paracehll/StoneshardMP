function scr_hand()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "CTA", -20);
            ds_map_add(other.data, "Hit_Chance", -20);
            ds_map_add(other.data, "FMB", 20);
            ds_map_add(other.data, "Healing_Received", -10);
            ds_map_add(other.data, "Pain_Limit", 15);
            ds_map_add(other.data, "Swimming_Cost", 2);
        }
    }
}
