event_inherited();

with (target)
{
    ds_map_replace(other.data, "Fire_Resistance", -35);
    ds_map_replace(other.data, "FMB", 10);
    ds_map_replace(other.data, "Miscast_Chance", 10);
    scr_enemy_toggle_flight(false);
}
