if (room != r_Brynn_SW)
{
    if (scr_quest_get_progress("VogtSmithBribe", "VogtSmithBribe_Find") == 1)
        scr_quest_next_target("VogtSmithBribe");
}

event_inherited();
