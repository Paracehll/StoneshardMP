event_inherited();

if (room == r_OrderPrisonInside)
{
    combat_array = ["Player"];
    
    if (ds_map_find_value(Body_Parts_map, "rhand") == 100)
    {
        scr_injuryChange(id, "rhand", -100);
        scr_enemy_toggle_flight(false);
    }
}
