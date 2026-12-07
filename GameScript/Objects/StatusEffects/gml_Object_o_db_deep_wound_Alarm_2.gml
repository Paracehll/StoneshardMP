event_inherited();

if (is_player(target))
{
    scr_psy_change("MoraleSituational", -15, "deep_wound");
}
else
{
    with (target)
        scr_unit_wound_morale(15);
}

if (ds_exists(data, ds_type_map))
{
    __dsDebuggerMapClear(data);
    
    if (is_player(target))
    {
        with (slot)
            wound_block = true;
        
        scr_random_speech("mid_deep_wound");
    }
}

scr_steam_achivment_whattimetobealive();
