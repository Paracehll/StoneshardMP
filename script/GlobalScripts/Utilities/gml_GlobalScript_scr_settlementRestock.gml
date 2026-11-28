function scr_settlementRestock(arg0 = "N/A", arg1 = false, arg2 = false, arg3 = true)
{
    var _villageArray;
    
    if (arg0 == "N/A")
        _villageArray = scr_glmap_getLocationByType("Settlement");
    else
        _villageArray = [scr_glmap_getLocation(arg0)];
    
    var _villageArrayLength = array_length(_villageArray);
    var _isRestock = false;
    
    for (var _i = 0; _i < _villageArrayLength; _i++)
    {
        var _villageData = _villageArray[_i];
        var _villageX = _villageData.x;
        var _villageY = _villageData.y;
        var _settlement_restock = scr_globaltile_get("Settlement_Restock", _villageX, _villageY);
        
        if (!_settlement_restock)
            continue;
        
        var _economic_data = scr_globaltile_get("economic_data", _villageX, _villageY);
        var _settlement_restock_timestamp = ds_map_find_value(_economic_data, "Settlement_Restock_Timestamp");
        var _hourPassed = scr_timeGetPassed(_settlement_restock_timestamp, 2);
        
        if (arg1 || _hourPassed >= _settlement_restock)
        {
            _isRestock = true;
            scr_settlementSupplyDemandAdd(_economic_data, _villageX, _villageY);
            var _npc_global_data = scr_globaltile_get("npc_data", _villageX, _villageY);
            var _size = ds_map_size(_npc_global_data);
            var _npc_key = ds_map_find_first(_npc_global_data);
            ds_map_set(_economic_data, "Settlement_Restock_Timestamp", scr_timeGetTimestamp());
            
            if (_villageData.name != "Brynn")
            {
                if (!arg2)
                {
                    ds_map_set(_economic_data, "BP_Fluctuation", random_range(-0.15, 0.15));
                    ds_map_set(_economic_data, "SP_Fluctuation", random_range(-0.15, 0.15));
                }
                else
                {
                    ds_map_set(_economic_data, "BP_Fluctuation", 0);
                    ds_map_set(_economic_data, "SP_Fluctuation", 0);
                }
            }
            
            for (var j = 0; j < _size; j++)
            {
                var _npc_data = ds_map_find_value_ext(_npc_global_data, _npc_key, -4);
                
                if (_npc_data)
                    ds_map_replace(_npc_data, "is_settlement_restock", true);
                
                _npc_key = ds_map_find_next(_npc_global_data, _npc_key);
            }
        }
    }
    
    if (_isRestock && arg3)
    {
        with (o_NPC)
        {
            if (!object_is_ancestor(object_index, o_npc_brynn_random_traders))
                scr_npc_restock();
        }
    }
}
