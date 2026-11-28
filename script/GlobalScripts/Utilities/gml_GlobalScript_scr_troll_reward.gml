function scr_troll_reward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        repeat (2)
        {
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(2000);
        }
        
        with (scr_inventory_add_weapon("Joust Cape", UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", 100);
    }
    
    scr_quest_set_progress("TrollHunt", "TrollHunt_GetReward", 1);
    scr_quest_set_complete("TrollHunt");
    scr_quest_set_progress("GovernorContract", "GovernorContract_FindWeber", 1);
    scr_quest_set_complete("GovernorContract");
    var _reputation = scr_globaltile_reputation_calc(1000);
    scr_globaltile_reputation_update(_reputation, global.mannshire_x, global.mannshire_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "TrollHunt"), global.mannshire_x, global.mannshire_y);
    var _mannshire = scr_glmap_getLocation("Mannshire");
    var _trollTower = scr_glmap_getLocation("TrollTower");
    scr_globaltile_reset(_trollTower.x, _trollTower.y, 191);
    scr_globaltile_set("isOpen", true, _trollTower.x, _trollTower.y);
    scr_globaltile_set("Owner", "Mannshire", _trollTower.x, _trollTower.y);
    scr_globaltile_set("jail", scr_globaltile_get("jail", _mannshire.x, _mannshire.y), _trollTower.x, _trollTower.y);
}

enum UnknownEnum
{
    Value_6 = 6
}
