position_tag = "GwynellsHouse_outside";
target = scr_globaltile_get_room();
start_depth = 1500;

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_SearchLab") <= 0)
    is_quest = true;
