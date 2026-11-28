if (!instance_exists(target))
{
    instance_destroy();
    exit;
}

event_inherited();

if (is_data_exist)
{
    scr_torso_light();
    ds_map_add(data, "Pain_Change", 0.1);
    
    if (is_player(target))
        ds_map_replace(data, "Morale_Change", -0.1);
}
