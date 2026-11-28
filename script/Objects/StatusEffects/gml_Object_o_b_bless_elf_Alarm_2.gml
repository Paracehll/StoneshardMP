with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Received_XP", 10);
    ds_map_add(other.data, "Hunger_Resistance", 10);
    ds_map_add(other.data, "Cooldown_Reduction", -5);
    ds_map_add(other.data, "FMB", -3);
    ds_map_add(other.data, "Miscast_Chance", -3);
    
    if (scr_npc_lines_black_tablet_check_bless_boost())
    {
        var _defense_boost = 5;
        ds_map_add(other.data, "Crit_Avoid", _defense_boost);
        ds_map_add(other.data, "Unholy_Resistance", _defense_boost);
    }
    
    if (!other.is_load)
    {
        scr_guiAnimation(16023, 1, 1);
        audio_play_sound(snd_altar_buff, 4, 0);
        
        if (is_player())
        {
            scr_characterStatsUpdateAdd("usedAltars", 1);
            
            if (scr_psy_time_check("BlessTime", 24, 2))
                scr_psy_change("SanityLifestyle", 1 * scr_psy_get("LifestyleSanityCoef", false, 1), "bless_elf");
        }
    }
}
