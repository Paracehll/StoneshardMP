target_array = [207024, 207024, 207024, 207024];

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_SearchCabinet") == 1)
    instance_destroy(id, 0);
