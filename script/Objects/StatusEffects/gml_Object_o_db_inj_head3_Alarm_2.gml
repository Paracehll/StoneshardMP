if (!instance_exists(target))
{
    instance_destroy();
    exit;
}

event_inherited();

if (is_data_exist)
{
    scr_head_deep();
    ds_map_add(data, "Pain_Change", 0.5);
    
    with (target)
    {
        ds_list_add(lock_mana_regen, 1);
        ds_list_add(lock_spells, 1);
    }
    
    if (is_player(target))
    {
        scr_random_speech("mid_deep_wound_head");
        scr_psy_change("SanitySituational", -15, "inj_head3");
    }
}
