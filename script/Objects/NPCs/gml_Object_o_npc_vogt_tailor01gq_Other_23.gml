if (room != r_Brynn_SW)
{
    if (scr_quest_get_progress("VogtTailorBribe", "VogtTailorBribe_Find") == 1)
        scr_quest_next_target("VogtTailorBribe");
}

event_inherited();
