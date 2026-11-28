event_inherited();

if (is_dialog)
{
    if (scr_quest_get_progress("GovernorContract", "GovernorContract_FindWeber") == 0)
    {
        scr_quest_set_progress("GovernorContract", "GovernorContract_FindWeber", 1);
        scr_quest_set_complete("GovernorContract");
    }
}
