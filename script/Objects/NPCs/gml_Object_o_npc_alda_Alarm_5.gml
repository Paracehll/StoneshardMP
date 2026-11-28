event_inherited();

if (scr_caravanFollowerExists(object_get_name(o_npc_alda_caravan)))
{
    target_array = target_array_switch;
    
    if (!scr_npc_get_global_info("packing_up"))
        instance_destroy_enemy_not_execute();
}
else if (!scr_quest_get_active("GatheringFollowersHuntress"))
{
    instance_destroy_enemy_not_execute();
}
