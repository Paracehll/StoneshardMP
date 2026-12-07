target_tag = "H2";
npc_sprite = 16850;

if (scr_quest_get_progress("GatheringFollowersHuntress", "GatheringFollowersHuntress_EnterGamekeeperHut") == 0)
    ds_list_add(work_sound_list, 36);
