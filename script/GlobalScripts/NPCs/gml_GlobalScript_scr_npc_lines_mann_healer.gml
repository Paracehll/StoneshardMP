function scr_priestMannshireHerbalistAccept01()
{
    if (scr_npc_lines_uncheck_village("HermitHut") && scr_dialogue_complete("priestMannshireHerbalistReject_pc") && !scr_dialogue_complete("priestMannshireHerbalistAccept01"))
        return true;
    
    return false;
}

function scr_priestMannshireHerbalistDead()
{
    if (scr_npc_lines_check_village("HermitHut") && scr_dialogue_complete("priestMannshireHerbalist00") && !scr_dialogue_complete("priestMannshireHerbalistDead"))
        return true;
    
    return false;
}

function scr_priestMannshireHerbalistBookReward()
{
    var _mannshire_data = scr_glmap_getLocation("Mannshire");
    var _mannshire_x = _mannshire_data.x;
    var _mannshire_y = _mannshire_data.y;
    var _reputation = scr_globaltile_reputation_calc(50);
    
    if (scr_quest_get_started("mannshireHerbalist"))
    {
        scr_globaltile_reputation_update(_reputation, _mannshire_x, _mannshire_y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "mannshireHerbalist"), _mannshire_x, _mannshire_y);
    }
    else
    {
        scr_globaltile_reputation_update(_reputation, _mannshire_x, _mannshire_y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("dialogue", _reputation), _mannshire_x, _mannshire_y);
    }
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 50);
    
    scr_delete_item(4817);
    scr_close_dialog();
}

function scr_priestMannshireHerbalistDeadReward()
{
    var _mannshire_data = scr_glmap_getLocation("Mannshire");
    var _mannshire_x = _mannshire_data.x;
    var _mannshire_y = _mannshire_data.y;
    var _reputation = scr_globaltile_reputation_calc(100);
    
    if (scr_quest_get_started("mannshireHerbalist"))
    {
        scr_globaltile_reputation_update(_reputation, _mannshire_x, _mannshire_y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "mannshireHerbalist"), _mannshire_x, _mannshire_y);
    }
    else
    {
        scr_globaltile_reputation_update(_reputation, _mannshire_x, _mannshire_y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("dialogue", _reputation), _mannshire_x, _mannshire_y);
    }
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 100);
    
    scr_dialogue_complete("priestMannshireHerbalistDead", true);
    
    with (o_npc_priest_mannshire)
    {
        var _timestamp = scr_timeGetTimestamp();
        scr_npc_set_global_info("reward_timestamp", _timestamp);
    }
    
    scr_quest_set_progress("mannshireHerbalist", "mannshireHerbalist_reward", 1);
    scr_quest_set_complete("mannshireHerbalist");
}

function scr_npc_lines_priestMannshire_rumor_open()
{
    scr_quest_set_progress("mannshireHerbalist", "mannshireHerbalist_find", 0);
    
    with (o_npc_priest_mannshire)
    {
        rumor_id = scr_rumors_choose("HermitHut");
        
        if (!__is_undefined(rumor_id))
            scr_rumors_open(id);
    }
    
    scr_close_dialog();
    scr_dialogue_complete("priestMannshireHerbalistAccept01", 1);
}

function scr_priestMannshireHerbalistOutcome()
{
    scr_dialogue_complete("priestMannshireHerbalistOutcome", 1);
    var _mannshire_data = scr_glmap_getLocation("Mannshire");
    var _mannshire_x = _mannshire_data.x;
    var _mannshire_y = _mannshire_data.y;
    var _reputation = scr_globaltile_reputation_calc(50);
    
    if (scr_quest_get_started("mannshireHerbalist"))
    {
        scr_globaltile_reputation_update(_reputation, _mannshire_x, _mannshire_y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "mannshireHerbalist"), _mannshire_x, _mannshire_y);
    }
    else
    {
        scr_globaltile_reputation_update(_reputation, _mannshire_x, _mannshire_y);
        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("dialogue", _reputation), _mannshire_x, _mannshire_y);
    }
    
    with (o_npc_priest_mannshire)
    {
        scr_npc_set_global_info("bonus_stock_size", 0.2);
        scr_npc_set_global_info("bonus_selling_price", -0.2);
        scr_npc_restock(true);
        var _timestamp = scr_timeGetTimestamp();
        scr_npc_set_global_info("restock_timestamp", _timestamp);
    }
    
    scr_trade_open();
}
