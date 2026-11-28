event_inherited();

with (target)
{
    ds_map_replace(other.data, "FMB", -3 * other.stage);
    ds_map_replace(other.data, "Daze_Chance", 10 * other.stage);
    ds_map_replace(other.data, "Stagger_Chance", 10 * other.stage);
    ds_map_replace(other.data, "Armor_Damage", 25 * other.stage);
}
