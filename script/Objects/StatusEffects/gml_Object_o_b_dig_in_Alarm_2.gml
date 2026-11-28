event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Damage_Received", -50);
    ds_map_add(other.data, "Healing_Received", 50);
    ds_map_add(other.data, "Knockback_Resistance", 300);
    animation_state = "dig_in";
}
