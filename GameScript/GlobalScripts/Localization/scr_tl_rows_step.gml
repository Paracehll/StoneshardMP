function scr_tl_rows_step(arg0)
{
    if (!tl_bld_active)
        return 0;
    
    var budget = arg0;
    var t0 = get_timer();
    
    if (!variable_global_exists("timeDataMap") || global.timeDataMap != tl_bld_tdm)
    {
        scr_tl_rows_abort();
        tl_hover_stamp = -1;
        return 0;
    }
    
    var locMap = -1;
    
    if (variable_global_exists("locationMap") && is_real(global.locationMap) && global.locationMap >= 0 && ds_exists(global.locationMap, ds_type_map))
        locMap = global.locationMap;
    
    if (!(is_real(tl_bld_seen_data) && tl_bld_seen_data >= 0 && ds_exists(tl_bld_seen_data, ds_type_map)) || !(is_real(tl_bld_seen_obj) && tl_bld_seen_obj >= 0 && ds_exists(tl_bld_seen_obj, ds_type_map)) || !(is_real(tl_bld_index) && tl_bld_index >= 0 && ds_exists(tl_bld_index, ds_type_map)))
    {
        scr_tl_rows_abort();
        tl_hover_stamp = -1;
        return 0;
    }
    
    var finished = false;
    
    if (locMap == -1)
    {
        tl_bld_rows = [];
        tl_bld_count = 0;
        finished = true;
    }
    
    var units = 0;
    var locKeyCount = is_array(tl_bld_lockeys) ? array_length(tl_bld_lockeys) : 0;
    var tKeyCount = is_array(tl_bld_tkeys) ? array_length(tl_bld_tkeys) : 0;
    
    while (!finished)
    {
        if (units > 0 && (get_timer() - t0) >= budget)
            break;
        
        units++;
        
        if (tl_bld_li < locKeyCount)
        {
            var loc = ds_map_find_value(locMap, tl_bld_lockeys[tl_bld_li]);
            tl_bld_li++;
            var found = scr_tl_collect_loc(loc, tl_bld_seen_data);
            var foundCount = array_length(found);
            
            for (var f = 0; f < foundCount; f++)
            {
                tl_bld_npcs[tl_bld_npc_count] = found[f];
                tl_bld_npc_count++;
            }
        }
        else if (tl_bld_ni < tl_bld_npc_count)
        {
            var npcEntry = tl_bld_npcs[tl_bld_ni];
            tl_bld_ni++;
            var res = scr_tl_collect_npc(scr_tl_at(npcEntry, 0, -1), scr_tl_at(npcEntry, 1, 0), scr_tl_at(npcEntry, 2, 0), tl_bld_table, tl_comms, tl_cats, locMap);
            
            if (is_array(res) && array_length(res) >= 2)
            {
                var rowKey = scr_tl_row_key(res[0]);
                
                if (!ds_map_exists(tl_bld_index, rowKey))
                    ds_map_add(tl_bld_index, rowKey, tl_bld_count);
                
                tl_bld_rows[tl_bld_count] = res[0];
                tl_bld_count++;
                
                if (res[1] != "")
                    ds_map_replace(tl_bld_seen_obj, res[1], 1);
            }
        }
        else if (tl_bld_ti < tKeyCount)
        {
            var objKey = tl_bld_tkeys[tl_bld_ti];
            tl_bld_ti++;
            
            if (!ds_map_exists(tl_bld_seen_obj, objKey))
            {
                var knownRow = scr_tl_collect_known(objKey, tl_bld_table, tl_comms, tl_cats);
                
                if (is_array(knownRow))
                {
                    var knownKey = scr_tl_row_key(knownRow);
                    
                    if (!ds_map_exists(tl_bld_index, knownKey))
                        ds_map_add(tl_bld_index, knownKey, tl_bld_count);
                    
                    tl_bld_rows[tl_bld_count] = knownRow;
                    tl_bld_count++;
                }
            }
        }
        else
        {
            finished = true;
        }
    }
    
    tl_bld_time += (get_timer() - t0);
    tl_bld_frames++;
    
    if (!finished)
        return 0;
    
    tl_hover_rows = tl_bld_rows;
    
    if (is_real(tl_row_index) && tl_row_index >= 0 && ds_exists(tl_row_index, ds_type_map))
        ds_map_destroy(tl_row_index);
    
    tl_row_index = tl_bld_index;
    tl_bld_index = -1;
    
    if (is_real(tl_buyer_cache) && tl_buyer_cache >= 0 && ds_exists(tl_buyer_cache, ds_type_map))
        ds_map_clear(tl_buyer_cache);
    
    tl_rows_gen++;
    var builtCount = tl_bld_count;
    var builtTime = tl_bld_time;
    var builtFrames = tl_bld_frames;
    var buildAgain = tl_bld_again;
    scr_tl_rows_abort();
    scr_tl_debug_log("rows", builtTime, " (" + string(builtCount) + " traders, " + string(builtFrames) + " frames)");
    scr_tl_hover_refresh(-4);
    
    if (buildAgain)
        scr_tl_rows_begin();
    
    return 1;
}
