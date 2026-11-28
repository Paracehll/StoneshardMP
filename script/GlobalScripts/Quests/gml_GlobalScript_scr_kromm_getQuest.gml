function scr_kromm_getQuest()
{
    scr_quest_set_progress("Brewery", "BreweryHelp", 0);
    scr_quest_set_progress("Brewery", "BreweryClear", -1);
    scr_quest_set_progress("BanditFarm", "BanditFarmFind", 0);
    var _bandit_farm = scr_glmap_getLocation("BanditFarm");
    var _bandit_farm_x = _bandit_farm.x;
    var _bandit_farm_y = _bandit_farm.y;
    var _is_open = scr_globaltile_get("isOpen", _bandit_farm_x, _bandit_farm_y);
    var _is_clear = scr_globaltile_get("isClear", _bandit_farm_x, _bandit_farm_y);
    scr_globaltile_reset(_bandit_farm_x, _bandit_farm_y);
    scr_globaltile_set("isOpen", _is_open, _bandit_farm_x, _bandit_farm_y);
    scr_globaltile_set("isClear", _is_clear, _bandit_farm_x, _bandit_farm_y);
    scr_close_dialog();
    
    with (o_npc_kromm)
        topic = "topicQuest";
}
