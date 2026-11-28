event_inherited();

if (scr_caravanFollowerExists("o_npc_leif_caravan") || !scr_quest_get_complete("GatheringFollowersQuartermaster"))
{
    if (!scr_npc_get_global_info("packing_up"))
        instance_destroy_enemy_not_execute();
}
