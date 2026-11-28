if (scr_quest_get_progress("AbbeyContract", "AbbeyContract_Travel") == 0)
{
    scr_quest_set_progress("AbbeyContract", "AbbeyContract_Travel", 1);
    scr_quest_set_progress("AbbeyContract", "AbbeyContract_FindKnud", 0);
}

instance_destroy();
