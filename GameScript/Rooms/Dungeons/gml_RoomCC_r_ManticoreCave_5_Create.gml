if (scr_quest_get_started("questManticore"))
{
    scr_quest_set_progress("questManticore", "questManticore_FindCave", 1);
    
    if (scr_quest_get_progress("questManticore", "questManticore_ExploreCave") < 0)
        scr_quest_set_progress("questManticore", "questManticore_ExploreCave", 0);
}
