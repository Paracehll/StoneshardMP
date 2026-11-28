function scr_kromm_completeQuest()
{
    scr_quest_set_progress("BanditFarm", "BanditFarmReward", 1);
    scr_quest_set_complete("BanditFarm");
    scr_close_dialog();
    scr_questBreweryKrommReward01();
    scr_quest_set_progress("Brewery", "BreweryHelp", 1);
    scr_globaltile_set("has_crime", 1);
    
    if (scr_quest_get_progress("Brewery", "BreweryOdarLied") == 1)
        scr_quest_set_progress("Brewery", "BreweryTellVerren", 0);
    else
        scr_quest_set_progress("Brewery", "BreweryOdarLied", 0);
    
    scr_quest_set_progress("Brewery", "BreweryClear", -1);
    scr_dialogue_perform_autosave();
}
