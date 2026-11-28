function scr_torso_deep()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "Damage_Received", 25);
            ds_map_add(other.data, "max_hp", -0.3 * max_hp);
            ds_map_add(other.data, "MP_Restoration", -20);
            ds_map_add(other.data, "Healing_Received", -35);
            ds_map_add(other.data, "Pain_Limit", 50);
        }
    }
}
