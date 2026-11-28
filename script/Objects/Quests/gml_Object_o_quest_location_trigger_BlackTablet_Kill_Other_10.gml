if (scr_quest_get_progress("BlackTablet", "BlackTablet_Kill") == 0)
{
    scr_dialogue_complete("__blacktablet_priestdead_flag", true);
    scr_dialogue_complete("__blacktablet_captivedead_flag", true);
}
