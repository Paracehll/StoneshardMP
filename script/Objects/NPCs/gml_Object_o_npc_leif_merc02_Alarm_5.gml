event_inherited();

if (!scr_quest_get_active("GatheringFollowersQuartermaster") || scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_CheckLeif") >= 0)
    instance_destroy_enemy_not_execute();
