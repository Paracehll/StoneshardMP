if (scr_quest_get_progress("BanditFarm", "BanditFarmReward") == 1)
{
    can_trade_array = [1, 1, 1, 0];
    topic = "topicMainHub";
}

event_inherited();
