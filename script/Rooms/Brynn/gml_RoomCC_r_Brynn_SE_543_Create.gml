if (image_index == 0 && scr_npc_lines_brynn_hunt_is_quest_available() && !scr_dialogue_complete("__brynnBoarHunt_flag_failed") && !(scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul") || scr_quest_get_complete("BrynnBoarHunt")))
    scr_audio_play_at_loop(295, 78);
