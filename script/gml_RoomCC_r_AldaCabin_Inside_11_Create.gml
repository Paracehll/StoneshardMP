dialog_id = "alda_intro";
variable_struct_set(dialog_variables, "IsEnterCabinState", true);
target = 607;

if (scr_dialogue_complete("hutAlda05A") || scr_dialogue_complete("hutAlda06"))
{
    if (scr_quest_get_progress("GatheringFollowersHuntress", "GatheringFollowersHuntress_EnterGamekeeperHut") == 0)
    {
        scr_quest_set_progress("GatheringFollowersHuntress", "GatheringFollowersHuntress_EnterGamekeeperHut", 1);
        scr_quest_set_progress("GatheringFollowersHuntress", "GatheringFollowersHuntress_PersuadeAlda", 0);
    }
}
