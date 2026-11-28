event_inherited();

if (is_player(target))
    scr_psy_change("MoraleSituational", -1, "db_stagger");

if (is_data_exist)
{
    with (target)
    {
        ds_map_add(other.data, "CTA", -50);
        ds_map_add(other.data, "EVS", -50);
        ds_map_add(other.data, "PRR", -50);
        ds_map_add(other.data, "Block_Recovery", -0.5 * Block_Recovery);
        ds_map_add(other.data, "CRT", -50);
        ds_map_add(other.data, "FMB", 50);
        ds_map_add(other.data, "Miscast_Chance", 50);
    }
    
    duration = min(duration, 2);
}
