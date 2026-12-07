event_inherited();

with (target)
{
    ds_map_replace(other.data, "FMB", 20);
    ds_map_replace(other.data, "Hit_Chance", -20);
    ds_map_replace(other.data, "CTA", -20);
    ds_map_replace(other.data, "EVS", -20);
    ds_map_replace(other.data, "CRT", -15);
    ds_map_add(other.data, "Morale_Change", -0.2);
}
