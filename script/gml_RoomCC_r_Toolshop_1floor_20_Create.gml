if (!(scr_quest_get_active("BrynnBoarHunt") && scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul")))
    is_execute = false;

target = 2759;
dialog_id = "brynn_hunt_outro";
time_to_end = 20;
