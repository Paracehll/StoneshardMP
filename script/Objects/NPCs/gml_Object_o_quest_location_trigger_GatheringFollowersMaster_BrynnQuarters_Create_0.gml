if (scr_quest_get_progress("GatheringFollowersMaster", "GatheringFollowersMaster_ReachGuildQuarter") == 0)
{
    scr_quest_set_progress("GatheringFollowersMaster", "GatheringFollowersMaster_ReachGuildQuarter", 1);
    scr_quest_set_progress("GatheringFollowersMaster", "GatheringFollowersMaster_AskTannery", 0);
    scr_quest_set_progress("GatheringFollowersMaster", "GatheringFollowersMaster_AskWoodworks", 0);
    scr_quest_set_progress("GatheringFollowersMaster", "GatheringFollowersMaster_AskSmithy", 0);
}

instance_destroy();
