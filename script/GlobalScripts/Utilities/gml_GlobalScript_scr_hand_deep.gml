function scr_hand_deep()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "CTA", -30);
            ds_map_add(other.data, "Hit_Chance", -30);
            ds_map_add(other.data, "FMB", 30);
            ds_map_add(other.data, "Healing_Received", -15);
            ds_map_add(other.data, "Pain_Limit", 25);
            ds_map_add(other.data, "Swimming_Cost", 3);
        }
    }
}
