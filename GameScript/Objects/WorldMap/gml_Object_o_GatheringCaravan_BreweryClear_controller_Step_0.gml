if (instance_exists(o_brewery_npc))
    exit;

if (scr_dialogue_complete("__brewery_route_ruined"))
{
    if (scr_quest_get_progress("Brewery", "BreweryFind") >= 0)
    {
        scr_quest_set_progress("Brewery", "BreweryFind", 1);
        
        if (scr_quest_get_progress("Brewery", "BreweryTellVerren") < 0)
        {
            scr_globalFractionSetCrime("OakenBrewery", 0, 0, 0);
            scr_quest_set_progress("Brewery", "BreweryClear", 1);
            scr_quest_set_progress("Brewery", "BreweryReward", 0);
        }
        
        if (scr_quest_get_started("BanditFarm"))
            scr_quest_set_complete("BanditFarm");
    }
    
    scr_globaltile_set("npcKilled", true);
    instance_destroy();
}
