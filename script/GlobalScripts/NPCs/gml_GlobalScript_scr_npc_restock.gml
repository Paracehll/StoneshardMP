function scr_npc_restock(arg0 = false, arg1 = -4, arg2 = -4)
{
    if (arg1 == 0 || arg2 == 0)
    {
        arg1 = village_xy[0];
        arg2 = village_xy[1];
    }
    
    var _globalData = scr_npc_get_global_data(id_name, arg1, arg2);
    
    if (_globalData == -4)
        return false;
    
    var _timestamp = scr_npc_get_global_info("restock_timestamp", _globalData);
    var _is_settlement_restock = scr_npc_get_global_info("is_settlement_restock", _globalData);
    
    if (_is_settlement_restock)
    {
        if (Global_Restock)
        {
            arg0 = true;
            _timestamp = scr_timeGetTimestamp();
            scr_npc_set_global_info("restock_timestamp", _timestamp, _globalData);
        }
        
        scr_npc_set_global_info("is_settlement_restock", false, _globalData);
    }
    
    if (_timestamp != -4)
    {
        var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
        
        if (arg0 || (_hoursPassed > 0 && Restock_Time != 0 && (Restock_Time - _hoursPassed) <= 0))
        {
            scr_npc_set_global_info("is_restock", true, _globalData);
            scr_globaltile_set("Trade_Seed", scr_globaltile_seed_get("Trade_Seed") + 1);
            
            if (Restock_Type == "Full")
            {
                if (!__is_undefined(ds_map_find_value(_globalData, "trade_list")))
                    __dsDebuggerListClear(ds_map_find_value(_globalData, "trade_list"));
                else
                    show_error_message("NPC Data Corrupted", object_get_name(object_index));
            }
            else if (Restock_Type == "Random")
            {
                var _contentList = ds_map_find_value(_globalData, "trade_list");
                var _size = ds_list_size(_contentList) - 1;
                var _free_slots = 0;
                
                for (var i = _size; i >= 0; i--)
                {
                    var _item_list = ds_list_find_value(_contentList, i);
                    
                    if (ds_list_find_value(_item_list, 0) != "o_inv_gold")
                    {
                        if (scr_chance_value(50))
                        {
                            _item_list = __dsDebuggerListDestroy(_item_list);
                            ds_list_delete(_contentList, i);
                            _free_slots++;
                        }
                    }
                }
                
                var _slot = scr_npc_get_global_info("item_slots_count", _globalData);
                scr_npc_set_global_info("item_slots_count", _slot + _free_slots, _globalData);
            }
            
            _timestamp = scr_timeGetTimestamp();
            scr_npc_set_global_info("restock_timestamp", _timestamp, _globalData);
            scr_npc_news_update(true);
            every_stock_update(arg0 && !_is_settlement_restock);
        }
        else if (Gold_Restock_Time != 0)
        {
            _timestamp = scr_npc_get_global_info("gold_restock_timestamp", _globalData);
            _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed > 0 && (Gold_Restock_Time - _hoursPassed) <= 0)
            {
                var _contentList = ds_map_find_value(_globalData, "trade_list");
                var _size = ds_list_size(_contentList) - 1;
                
                for (var i = _size; i >= 0; i--)
                {
                    var _item_list = ds_list_find_value(_contentList, i);
                    
                    if (ds_list_find_value(_item_list, 0) == "o_inv_gold")
                    {
                        _item_list = __dsDebuggerListDestroy(_item_list);
                        ds_list_delete(_contentList, i);
                    }
                }
                
                scr_npc_set_global_info("is_restock_gold", true, _globalData);
                _timestamp = scr_timeGetTimestamp();
                scr_npc_set_global_info("gold_restock_timestamp", _timestamp, _globalData);
            }
        }
    }
    else
    {
        _timestamp = scr_timeGetTimestamp();
        scr_npc_set_global_info("restock_timestamp", _timestamp);
    }
}
