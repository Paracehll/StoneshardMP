function scr_npc_restock_time_get(arg0 = id)
{
    if (instance_exists(arg0) && variable_instance_exists(arg0, "data") && is_numeric(arg0.data) && ds_exists(arg0.data, ds_type_map) && ds_map_find_value_ext(arg0.data, "idName", "") == "bounty_shop_contract")
    {
        var _bounty_restock_timestamp = ds_map_find_value_ext(arg0.data, "bounty_shop_restock_timestamp", scr_timeGetTimestamp());
        var _bounty_restock_hours = variable_instance_get_ext(arg0, "Restock_Time", 72);
        return max(0, _bounty_restock_hours - scr_timeGetPassed(_bounty_restock_timestamp, 2)) / 24;
    }
    
    var _restock_time_individual = 99999999;
    var _restock_time_global = 99999999;
    
    with (arg0)
    {
        var _village_x = village_xy[0];
        var _village_y = village_xy[1];
        
        if (Restock_Time != 0)
        {
            var _timestamp = scr_npc_get_global_info("restock_timestamp");
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            _restock_time_individual = Restock_Time - _hoursPassed;
        }
        
        if (Global_Restock)
        {
            var _economic_data = scr_globaltile_get("economic_data", _village_x, _village_y);
            
            if (ds_exists(_economic_data, ds_type_map))
            {
                var _settlement_restock_time = scr_globaltile_get("Settlement_Restock", _village_x, _village_y);
                var _settlement_restock_timestamp = ds_map_find_value(_economic_data, "Settlement_Restock_Timestamp");
                var _hoursPassed = scr_timeGetPassed(_settlement_restock_timestamp, 2);
                _restock_time_global = _settlement_restock_time - _hoursPassed;
            }
        }
    }
    
    return min(_restock_time_individual, _restock_time_global) / 24;
}
