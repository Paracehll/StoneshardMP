function scr_feet_light()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "EVS", -7.5);
            ds_map_add(other.data, "MP", -0.075 * max_mp);
            ds_map_add(other.data, "Knockback_Resistance", -10);
            ds_map_add(other.data, "Crit_Avoid", -5);
            ds_map_add(other.data, "Healing_Received", -5);
            ds_map_add(other.data, "Pain_Limit", 15);
            ds_map_add(other.data, "Swimming_Cost", 1);
        }
    }
}
