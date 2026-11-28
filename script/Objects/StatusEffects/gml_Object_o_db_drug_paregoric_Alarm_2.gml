event_inherited();

with (target)
{
    ds_map_replace(other.data, "Cooldown_Reduction", 25);
    ds_map_replace(other.data, "MP_Restoration", -10);
    ds_map_replace(other.data, "Abilities_Energy_Cost", 25);
    ds_map_replace(other.data, "Sanity_Change", -0.1);
}
