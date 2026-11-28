event_inherited();

if (is_disarm && !is_dialog)
{
    if (room == r_AldaCabin && scr_quest_get_active("GatheringFollowersHuntress"))
        scr_npc_lines_verren_caravan_hiring_alda_start_dialogue("trap_disarmed");
}
