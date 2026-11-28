event_inherited();

if (is_data_exist)
{
    with (target)
    {
        ds_map_replace(other.data, "Damage_Received", -5 * other.stage);
        ds_map_replace(other.data, "Block_Recovery", 5 * other.stage);
        ds_map_replace(other.data, "CTA", 7 * other.stage);
        ds_map_replace(other.data, "Knockback_Resistance", 10 * other.stage);
        ds_map_replace(other.data, "Stun_Resistance", 10 * other.stage);
    }
}
