function scr_head()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "Cooldown_Reduction", 50);
            ds_map_add(other.data, "Hit_Chance", -20);
            ds_map_add(other.data, "Stun_Resistance", -20);
            ds_map_add(other.data, "Healing_Received", -20);
            ds_map_add(other.data, "VSN", -2);
            ds_map_add(other.data, "Pain_Limit", 35);
        }
    }
}
