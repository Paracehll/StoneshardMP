event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "CRT", 3 * other.stage);
    ds_map_add(other.data, "Knockback_Chance", 10 * other.stage);
    ds_map_add(other.data, "Armor_Piercing", 10 * other.stage);
    ds_map_add(other.data, "Stagger_Chance", 15 * other.stage);
}
