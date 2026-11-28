event_inherited();

with (target)
{
    ds_map_replace(other.data, "Abilities_Energy_Cost", -5 * other.stage);
    ds_map_replace(other.data, "MP_Restoration", 10 * other.stage);
    ds_map_replace(other.data, "CRT", 3 * other.stage);
    ds_map_replace(other.data, "Pain_Resistance", 10 * other.stage);
    ds_map_replace(other.data, "Damage_Received", -3 * other.stage);
}
