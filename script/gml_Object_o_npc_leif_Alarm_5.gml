event_inherited();

if (scr_caravanFollowerExists("o_npc_leif_caravan") || scr_quest_get_progress("GatheringFollowersQuartermaster", "GatheringFollowersQuartermaster_MeetLeifAtCamp") == 1)
{
    target_array = target_array_switch;
    
    if (!scr_npc_get_global_info("packing_up"))
        instance_destroy_enemy_not_execute();
}
else if (!scr_quest_get_active("GatheringFollowersQuartermaster"))
{
    instance_destroy_enemy_not_execute();
}
