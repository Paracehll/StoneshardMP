event_inherited();

if (is_full_destroy)
{
    if (cough_snd >= 0 && audio_is_playing(cough_snd))
        audio_stop_sound(cough_snd);
    
    scr_dialogue_complete("__vineryThief_flag_killed", true);
    
    if (scr_quest_get_active("VineryThief"))
    {
        scr_quest_set_progress("VineryThief", "VineryThief_FindThief", 1);
        
        if (scr_quest_get_progress("VineryThief", "VineryThief_ReturnWine") == -1)
            scr_quest_set_progress("VineryThief", "VineryThief_ReturnWine", 0);
    }
}
