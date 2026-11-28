function scr_torso()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "Damage_Received", 15);
            ds_map_add(other.data, "max_hp", -0.2 * max_hp);
            ds_map_add(other.data, "MP_Restoration", -10);
            ds_map_add(other.data, "Healing_Received", -25);
            ds_map_add(other.data, "Pain_Limit", 35);
        }
    }
}
