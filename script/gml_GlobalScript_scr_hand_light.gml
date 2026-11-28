function scr_hand_light()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "CTA", -10);
            ds_map_add(other.data, "Hit_Chance", -10);
            ds_map_add(other.data, "FMB", 10);
            ds_map_add(other.data, "Healing_Received", -5);
            ds_map_add(other.data, "Pain_Limit", 10);
            ds_map_add(other.data, "Swimming_Cost", 1);
        }
    }
}
