event_inherited();

with (target)
{
    ds_map_add(other.data, "Shock_Resistance", -20);
    ds_map_add(other.data, "Knockback_Resistance", -7.5);
    ds_map_add(other.data, "Stun_Resistance", -5);
    ds_map_add(other.data, "Cooldown_Reduction", 10);
}
