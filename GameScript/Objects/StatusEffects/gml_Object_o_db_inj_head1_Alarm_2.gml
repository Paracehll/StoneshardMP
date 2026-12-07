if (!instance_exists(target))
{
    instance_destroy();
    exit;
}

event_inherited();

if (is_data_exist)
{
    scr_head_light();
    ds_map_add(data, "Pain_Change", 0.15);
    
    if (is_player(target))
        scr_psy_change("SanitySituational", -5, "inj_head1");
}
