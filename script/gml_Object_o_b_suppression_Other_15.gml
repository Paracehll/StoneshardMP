event_inherited();

with (target)
{
    ds_map_replace(other.data, "Immob_Chance", 5 * other.stage);
    ds_map_replace(other.data, "Cooldown_Reduction", -5 * other.stage);
    ds_map_replace(other.data, "Knockback_Chance", 10 * other.stage);
    ds_map_replace(other.data, "Skills_Energy_Cost", -5 * other.stage);
    ds_map_replace(other.data, "Bleeding_Chance", 10 * other.stage);
}
