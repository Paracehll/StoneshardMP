event_inherited();

if (is_full_destroy)
{
    scr_quest_discard("GatheringFollowersHuntress", true);
    scr_caravanFollowerRemove("o_npc_alda_caravan");
    scr_npc_set_global_info("packing_up", false);
}
