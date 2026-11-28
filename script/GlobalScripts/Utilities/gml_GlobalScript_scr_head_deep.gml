function scr_head_deep()
{
    if (ds_exists(data, ds_type_map))
    {
        with (target)
        {
            ds_map_add(other.data, "Cooldown_Reduction", 100);
            ds_map_add(other.data, "Hit_Chance", -35);
            ds_map_add(other.data, "Stun_Resistance", -35);
            ds_map_add(other.data, "Healing_Received", -30);
            ds_map_add(other.data, "VSN", -4);
            ds_map_add(other.data, "Pain_Limit", 50);
        }
    }
}
