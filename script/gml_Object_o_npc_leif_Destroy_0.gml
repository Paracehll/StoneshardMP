event_inherited();

if (is_full_destroy)
{
    scr_quest_discard("GatheringFollowersQuartermaster", true);
    scr_caravanFollowerRemove("o_npc_leif_caravan");
    scr_npc_set_global_info("packing_up", false);
    instance_destroy(o_dialogue_start_trigger_leif_quarrel);
}
