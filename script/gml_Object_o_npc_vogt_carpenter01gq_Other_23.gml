if (scr_quest_get_progress("VogtCarpenterBribe", "VogtCarpenterBribe_Find") == 1 && room != r_Brynn_SW)
    scr_quest_next_target("VogtCarpenterBribe");

event_inherited();
