function scr_npc_mann_smith_miniquest_reward(arg0 = false)
{
    if (arg0)
        return scr_instance_exists_item(5058) >= 5;
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 300);
    
    with (o_npc_smith_mannshire)
        scr_npc_set_global_info("bonus_selling_price", -0.05);
    
    var _reputation = scr_globaltile_reputation_calc(100);
    scr_globaltile_reputation_update(_reputation, global.mannshire_x, global.mannshire_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("comission", _reputation, "N/A", "fetchDietrich"), global.mannshire_x, global.mannshire_y);
    
    repeat (5)
        scr_delete_item(5058);
    
    scr_achievement_FetchThis_complete("fetchDietrich");
}
