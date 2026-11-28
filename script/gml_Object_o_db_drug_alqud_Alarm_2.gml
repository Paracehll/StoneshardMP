event_inherited();

with (target)
{
    ds_map_replace(other.data, "max_mp", -0.25 * max_mp);
    ds_map_replace(other.data, "MP_Restoration", -25);
    ds_map_add(other.data, "Abilities_Energy_Cost", 20);
    ds_map_add(other.data, "Morale_Change", -0.05);
}
