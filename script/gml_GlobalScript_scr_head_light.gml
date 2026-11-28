function scr_head_light()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "Cooldown_Reduction", 25);
            ds_map_add(other.data, "Hit_Chance", -10);
            ds_map_add(other.data, "Stun_Resistance", -10);
            ds_map_add(other.data, "Healing_Received", -10);
            ds_map_add(other.data, "VSN", -1);
            ds_map_add(other.data, "Pain_Limit", 25);
        }
    }
}
