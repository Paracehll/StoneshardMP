if (!instance_exists(target))
{
    instance_destroy();
    exit;
}

event_inherited();

if (is_data_exist)
{
    scr_head();
    ds_map_add(data, "Pain_Change", 0.25);
    
    if (is_player(target))
    {
        scr_random_speech("mid_deep_wound_head");
        scr_psy_change("SanitySituational", -10, "inj_head2");
    }
}
