event_inherited();

if (!scr_dialogue_complete("verren_guinnelHouse06") && room == r_GuinnelHouse)
    scr_dialogue_start();

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_LabDescend") <= 0 && room == r_GuinnelLab)
    scr_dialogue_start();
