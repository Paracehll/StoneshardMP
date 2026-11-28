event_inherited();

with (target)
{
    ds_map_replace(other.data, "Hit_Chance", math_round(5));
    ds_map_replace(other.data, "FMB", math_round(-5));
    ds_map_replace(other.data, "Cooldown_Reduction", math_round(-10));
    ds_map_replace(other.data, "Skills_Energy_Cost", math_round(-10));
}
