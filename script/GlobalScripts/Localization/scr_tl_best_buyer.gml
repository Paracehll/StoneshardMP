function scr_tl_best_buyer()
{
    var result = ["", "", false];
    
    if (!instance_exists(o_trader_lookup) || base_price == 0)
        return result;
    
    if (variable_global_exists("tl_menu_sell_planner") && !global.tl_menu_sell_planner)
        return result;
    
    if (object_index == o_inv_moneybag || object_is_ancestor(object_index, c_inv_moneybag) || instance_is(id, 4776))
        return result;
    
    var t0 = get_timer();
    var comms = o_trader_lookup.tl_comms;
    var commCount = is_array(comms) ? array_length(comms) : 0;
    var commIdx = -1;
    var objName = object_get_name(object_index);
    
    for (var c = 0; c < commCount; c++)
    {
        if (objName == ("o_inv_comm_" + comms[c]))
            commIdx = c;
    }
    
    var units = 1;
    
    if (can_stack && is_real(stack) && stack > 0)
        units = stack;
    
    var rows = scr_tl_hover_rows();
    var rowCount = is_array(rows) ? array_length(rows) : 0;
    
    if (rowCount == 0)
        return result;
    
    var cache = -1;
    var mem = -1;
    var rowIndex = -1;
    
    with (o_trader_lookup)
    {
        if (variable_instance_exists(id, "tl_buyer_cache") && is_real(tl_buyer_cache) && tl_buyer_cache >= 0 && ds_exists(tl_buyer_cache, ds_type_map))
            cache = tl_buyer_cache;
        
        if (variable_instance_exists(id, "tl_best_mem") && is_real(tl_best_mem) && tl_best_mem >= 0 && ds_exists(tl_best_mem, ds_type_map))
            mem = tl_best_mem;
        
        if (variable_instance_exists(id, "tl_row_index") && is_real(tl_row_index) && tl_row_index >= 0 && ds_exists(tl_row_index, ds_type_map))
            rowIndex = tl_row_index;
    }
    
    var cacheKey = scr_tl_buyer_key();
    
    if (cache >= 0)
    {
        var cached = ds_map_find_value(cache, cacheKey);
        
        if (is_array(cached) && array_length(cached) >= 3)
            return [cached[0], cached[1], cached[2]];
    }
    
    var itemTags = (commIdx >= 0) ? -1 : scr_tl_item_tags();
    var kindKey = scr_tl_buyer_kind(commIdx);
    
    if (mem >= 0 && rowIndex >= 0)
    {
        var lastKey = ds_map_find_value(mem, kindKey);
        
        if (is_string(lastKey))
        {
            var lastIdx = ds_map_find_value(rowIndex, lastKey);
            
            if (is_real(lastIdx) && lastIdx >= 0 && lastIdx < rowCount)
            {
                var lastRow = rows[lastIdx];
                var lastOffer = scr_tl_buyer_offer(lastRow, commIdx, units, itemTags);
                var lastGold = scr_tl_at(lastRow, 3, -1);
                
                if (lastOffer > 0 && (lastGold < 0 || lastGold >= lastOffer))
                    result = scr_tl_buyer_text(lastRow, lastOffer, false);
            }
        }
    }
    
    var itemId = id;
    
    with (o_trader_lookup)
        scr_tl_job_start(itemId, cacheKey, kindKey, commIdx, units, itemTags);
    
    var spent = get_timer() - t0;
    
    if (spent >= 500)
        scr_tl_debug_log("hover", spent, "");
    
    return result;
}
