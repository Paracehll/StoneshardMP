event_inherited();

if (scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_FindVerren") >= 0 || scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_FindVerrenAlt") >= 0)
    instance_destroy_enemy_not_execute();
