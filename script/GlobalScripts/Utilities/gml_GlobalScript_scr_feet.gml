function scr_feet()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "EVS", -15);
            ds_map_add(other.data, "MP", -0.15 * max_mp);
            ds_map_add(other.data, "Crit_Avoid", -10);
            ds_map_add(other.data, "Knockback_Resistance", -20);
            ds_map_add(other.data, "Healing_Received", -10);
            ds_map_add(other.data, "Pain_Limit", 25);
            ds_map_add(other.data, "Swimming_Cost", 2);
        }
    }
}
