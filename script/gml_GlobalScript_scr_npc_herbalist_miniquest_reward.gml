function scr_npc_herbalist_miniquest_reward(arg0 = false)
{
    if (arg0)
        return scr_instance_exists_item(5159) && scr_instance_exists_item(5165) && scr_instance_exists_item(5147);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        repeat (2)
            scr_inventory_add_item(choose(5186));
    }
    
    scr_delete_item(5159);
    scr_delete_item(5165);
    scr_delete_item(5147);
    
    with (o_npc_herbalist_osbrook)
        scr_npc_set_global_info("bonus_selling_price", -0.05);
    
    var _reputation = scr_globaltile_reputation_calc(100);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("comission", _reputation, "N/A", "fetchFried"), global.osbrook_x, global.osbrook_y);
    scr_achievement_FetchThis_complete("fetchFried", "fetchFried_find1");
}
