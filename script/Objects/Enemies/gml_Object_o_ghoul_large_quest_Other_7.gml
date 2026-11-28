if (sprite_index == s_questghoul_start)
{
    if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_FindBoar") == 0)
    {
        scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_FindBoar", 1);
        scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul", 0);
    }
    
    ai_is_on = true;
    scr_allturn();
    scr_camera_set_target(5376);
    scr_cutscene_stop();
}

event_inherited();
