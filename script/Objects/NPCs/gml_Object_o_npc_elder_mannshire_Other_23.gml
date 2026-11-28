event_inherited();

if (is_dialog)
{
    if (scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_FindKnud") == 0)
        scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_FindKnud", 1);
    
    with (o_diary_controller)
        is_execute = true;
}
