event_inherited();
topic = "topic0";

if (scr_quest_get_started("BanditFarm"))
    topic = "topicQuest";

if (scr_quest_get_progress("BanditFarm", "BanditFarmReward") == 1)
{
    topic = "topicHub";
    can_trade_array = [1, 1, 1, 0];
    scr_questBreweryKrommReward01();
}

if ((room == r_BreweryInside01floor && scr_globaltile_get("room_type") == "r_OakenBreweryPre") || scr_globaltile_get("room_type") == "r_OakenBreweryOsbrook")
{
    instance_destroy_enemy_not_execute();
}
else
{
    var _room_type = scr_globaltile_get("room_type");
    
    if (_room_type == "r_OakenBreweryFree")
        topic = "topicHub";
    else if (_room_type == "r_OakenBreweryPre" && room != r_OakenBreweryPre)
        instance_destroy_enemy_not_execute();
}
