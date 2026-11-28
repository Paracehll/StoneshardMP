function scr_npc_merchant_miniquest_reward(arg0 = false)
{
    if (arg0)
        return scr_instance_exists_item(5105) && scr_instance_exists_item(5087);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 700);
    
    scr_delete_item(5105);
    scr_delete_item(5087);
    var _reputation = scr_globaltile_reputation_calc(100);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("comission", _reputation, "N/A", "fetchBert"), global.osbrook_x, global.osbrook_y);
    
    with (o_npc_merchant_osbrook)
        scr_npc_set_global_info("bonus_buying_price", 0.05);
    
    scr_achievement_FetchThis_complete("fetchBert", "fetchBert_find1");
}
