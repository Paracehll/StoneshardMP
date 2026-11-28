event_inherited();

if (!is_load && !is_player(target))
{
    with (target)
        scr_unit_wound_morale(5);
}

if (is_player(target))
    scr_psy_change("MoraleSituational", -5, "db_light_wound");

if (is_data_exist)
{
    __dsDebuggerMapClear(data);
    
    if (is_player(target))
        scr_random_speech("light_wound");
}
