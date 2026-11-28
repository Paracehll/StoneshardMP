function scr_caravanFollowerRemove(arg0 = "o_npc_darrel_caravan")
{
    var _loyalty = 0;
    var _followerListSize = ds_list_size(global.caravanFollowersList);
    var _caravan_spending_time = 0;
    
    for (var i = 0; i < _followerListSize; i++)
    {
        var _followerData = ds_list_find_value(global.caravanFollowersList, i);
        
        if (ds_map_find_value(_followerData, "npc_key") == arg0)
        {
            _loyalty = ds_map_find_value(_followerData, "loyalty");
            _caravan_spending_time = ds_map_find_value(_followerData, "caravan_spending_time");
            _followerData = __dsDebuggerMapDestroy(_followerData);
            ds_list_delete(global.caravanFollowersList, i);
            
            if (arg0 == "o_npc_alda_caravan")
                scr_playerPerkDelete(62);
            
            break;
        }
    }
    
    var _npc_id = __asset_get_index(arg0);
    
    if (_npc_id >= 0)
    {
        with (_npc_id)
        {
            if (!__is_undefined(_loyalty))
                scr_npc_set_global_info("loyalty", _loyalty);
            
            if (!__is_undefined(_caravan_spending_time))
                scr_npc_set_global_info("caravan_spending_time", _caravan_spending_time);
            
            target_array_switch = [quit_target, quit_target, quit_target, quit_target];
            target_array = target_array_switch;
            can_trade_array = [0, 0, 0, 0];
        }
    }
}
