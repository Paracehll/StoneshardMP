alarm[0] = 5;

if (!instance_exists(o_Bandit) && scr_quest_get_progress("BanditFarm", "BanditFarmClear") == 0)
{
    if (!scr_dialogue_complete("__brewery_route_ruined"))
    {
        scr_quest_set_progress("BanditFarm", "BanditFarmClear", 1);
        scr_quest_set_progress("BanditFarm", "BanditFarmReward", 0);
    }
    
    instance_destroy();
}
