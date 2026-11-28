event_inherited();

if (room == r_Brynn_SE)
{
    if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MeetVerren") < 0 || scr_quest_get_complete("questGuinnelAnswers") || scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_SearchLab") == 1)
    {
        instance_destroy_enemy_not_execute();
        exit;
    }
}

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MeetVerren") == 1 && room == r_Brynn_SE)
{
    target_array = [154169, 154169, 154169, 154169];
}
else if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_FindClues") == 1 && room == r_GuinnelHouse)
{
    target_array = [207025, 207025, 207025, 207025];
}
else if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_SearchCabinet") == 1 && room == r_GuinnelHouse)
{
    target_array = [207026, 207026, 207026, 207026];
}
else if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToCamp") >= 0)
{
    faction_key = "Neutral";
    scr_globaltile_dungeon_special_set_reset();
}
