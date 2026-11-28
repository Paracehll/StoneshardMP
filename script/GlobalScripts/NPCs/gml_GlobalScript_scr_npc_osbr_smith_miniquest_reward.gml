function scr_npc_osbr_smith_miniquest_reward(arg0 = false)
{
    var _target_count = 3;
    var _item_array = ["Battle Cleaver", "Homemade Blade"];
    var _item_count = array_length(_item_array);
    
    if (arg0)
    {
        var _count = 0;
        
        for (var i = 0; i < _item_count; i++)
            _count += scr_instance_exists_item(_item_array[i]);
        
        if (_count < 3)
            return false;
        
        return true;
    }
    
    while (array_length(_item_array) > 0 && _target_count > 0)
    {
        var _item_name = array_pop(_item_array);
        var _count = min(_target_count, scr_instance_exists_item(_item_name));
        
        if (_count > 0)
        {
            repeat (_count)
                scr_delete_item(_item_name);
            
            _target_count -= _count;
        }
    }
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 150);
    
    with (o_npc_smith_osbrook)
        scr_npc_set_global_info("bonus_selling_price", -0.05);
    
    var _reputation = scr_globaltile_reputation_calc(100);
    scr_globaltile_reputation_update(_reputation, global.osbrook_x, global.osbrook_y);
    var _log_type = scr_settlementReputationLogCreate("comission", _reputation, "N/A", "fetchJebar");
    scr_globaltile_reputation_log(_log_type, global.osbrook_x, global.osbrook_y);
    scr_achievement_FetchThis_complete("fetchJebar");
}
