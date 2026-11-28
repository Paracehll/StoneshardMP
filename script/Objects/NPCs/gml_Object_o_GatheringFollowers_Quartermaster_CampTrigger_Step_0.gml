if (place_meeting(x, y, o_player))
{
    scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_VisitLeifCamp", 1);
    scr_quest_set_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_SortOutConflict", 0);
    instance_destroy();
}
