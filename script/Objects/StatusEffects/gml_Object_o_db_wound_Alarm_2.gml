event_inherited();

if (is_player(target))
{
    scr_psy_change("MoraleSituational", -10, "db_wound");
}
else
{
    with (target)
        scr_unit_wound_morale(10);
}

if (is_data_exist)
{
    __dsDebuggerMapClear(data);
    
    if (is_player(target))
        scr_random_speech("mid_deep_wound");
}
