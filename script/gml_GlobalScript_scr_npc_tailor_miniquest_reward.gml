function scr_npc_tailor_miniquest_reward(arg0 = false)
{
    if (arg0)
        return scr_instance_exists_item(5104);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 750);
    
    scr_delete_item(5104);
    var _reputation = scr_globaltile_reputation_calc(100);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("comission", _reputation, "N/A", "fetchOrmond"), global.osbrook_x, global.osbrook_y);
    
    with (o_npc_tailor_osbrook)
        scr_npc_get_global_info("bonus_selling_price", -0.05);
    
    scr_achievement_FetchThis_complete("fetchOrmond");
}
