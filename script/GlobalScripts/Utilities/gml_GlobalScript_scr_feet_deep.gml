function scr_feet_deep()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "EVS", -30);
            ds_map_add(other.data, "MP", -0.25 * max_mp);
            ds_map_add(other.data, "Knockback_Resistance", -35);
            ds_map_add(other.data, "Crit_Avoid", -20);
            ds_map_add(other.data, "Healing_Received", -15);
            ds_map_add(other.data, "Pain_Limit", 35);
            ds_map_add(other.data, "Swimming_Cost", 3);
        }
    }
}
