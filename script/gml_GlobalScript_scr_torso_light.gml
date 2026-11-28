function scr_torso_light()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "Damage_Received", 7.5);
            ds_map_add(other.data, "max_hp", -0.1 * max_hp);
            ds_map_add(other.data, "MP_Restoration", -5);
            ds_map_add(other.data, "Healing_Received", -15);
            ds_map_add(other.data, "Pain_Limit", 20);
        }
    }
}
