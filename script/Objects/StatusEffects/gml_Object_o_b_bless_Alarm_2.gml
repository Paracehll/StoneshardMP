event_inherited();

if (is_player(target) && scr_psy_time_check("BlessTime", 24, 2))
    scr_psy_change("SanityLifestyle", 1 * scr_psy_get("LifestyleSanityCoef", false, 1), "bless");

with (target)
{
    __dsDebuggerMapClear(other.data);
    var _defense_boost = 0;
    
    if (scr_npc_lines_black_tablet_check_bless_boost())
        _defense_boost = 6;
    
    ds_map_add(other.data, "Received_XP", 5);
    ds_map_add(other.data, "Sacred_Damage", 1);
    ds_map_add(other.data, "Fortitude", 9);
    ds_map_add(other.data, "Crit_Avoid", 9 + _defense_boost);
    ds_map_add(other.data, "Unholy_Resistance", 9 + _defense_boost);
    
    if (!other.is_load)
    {
        scr_guiAnimation(2043, 1, 1);
        audio_play_sound(snd_altar_buff, 4, 0);
        
        if (is_player())
            scr_characterStatsUpdateAdd("usedAltars", 1);
    }
}
