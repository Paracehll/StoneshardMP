function scr_tl_job_step(arg0)
{
    if (!tl_job_active && !scr_tl_job_next())
        return 0;
    
    var item = tl_job_item;
    
    if (!instance_exists(item) || !scr_tl_hover_open(item))
    {
        tl_job_active = false;
        tl_job_rows = [];
        tl_job_tags = -1;
        return 0;
    }
    
    if (tl_job_gen != tl_rows_gen)
    {
        tl_job_rows = is_array(tl_hover_rows) ? tl_hover_rows : [];
        tl_job_gen = tl_rows_gen;
        tl_job_pos = 0;
        tl_job_best_price = -1;
        tl_job_best_row = -1;
        tl_job_any_price = -1;
        tl_job_any_row = -1;
    }
    
    var budget = arg0;
    var t0 = get_timer();
    var rows = is_array(tl_job_rows) ? tl_job_rows : [];
    var rowCount = array_length(rows);
    var pos = tl_job_pos;
    var bestPrice = tl_job_best_price;
    var bestRow = tl_job_best_row;
    var anyPrice = tl_job_any_price;
    var anyRow = tl_job_any_row;
    var commIdx = tl_job_comm;
    var units = tl_job_units;
    var tags = tl_job_tags;
    var done = 0;
    
    with (item)
    {
        while (pos < rowCount)
        {
            if (done > 0 && (get_timer() - t0) >= budget)
                break;
            
            var row = rows[pos];
            var offer = scr_tl_buyer_offer(row, commIdx, units, tags);
            
            if (offer > 0)
            {
                if (offer > anyPrice)
                {
                    anyPrice = offer;
                    anyRow = pos;
                }
                
                var gold = scr_tl_at(row, 3, -1);
                
                if ((gold < 0 || gold >= offer) && offer > bestPrice)
                {
                    bestPrice = offer;
                    bestRow = pos;
                }
            }
            
            pos++;
            done++;
        }
    }
    
    tl_job_pos = pos;
    tl_job_best_price = bestPrice;
    tl_job_best_row = bestRow;
    tl_job_any_price = anyPrice;
    tl_job_any_row = anyRow;
    tl_job_time += (get_timer() - t0);
    tl_job_frames++;
    
    if (pos < rowCount)
        return 0;
    
    var result = ["", "", false];
    var pickRow = -1;
    
    if (bestRow >= 0)
    {
        pickRow = bestRow;
        result = scr_tl_buyer_text(rows[bestRow], bestPrice, false);
    }
    else if (anyRow >= 0)
    {
        pickRow = anyRow;
        result = scr_tl_buyer_text(rows[anyRow], anyPrice, true);
    }
    
    if (pickRow >= 0 && is_real(tl_best_mem) && tl_best_mem >= 0 && ds_exists(tl_best_mem, ds_type_map))
        ds_map_replace(tl_best_mem, tl_job_kind, scr_tl_row_key(rows[pickRow]));
    
    var keyNow = "";
    
    with (item)
        keyNow = scr_tl_buyer_key();
    
    var stored = false;
    
    if (keyNow == tl_job_key && is_real(tl_buyer_cache) && tl_buyer_cache >= 0 && ds_exists(tl_buyer_cache, ds_type_map))
    {
        ds_map_replace(tl_buyer_cache, tl_job_key, [result[0], result[1], result[2]]);
        stored = true;
    }
    
    tl_job_active = false;
    tl_job_rows = [];
    tl_job_tags = -1;
    scr_tl_debug_log("best buyer", tl_job_time, " (" + string(rowCount) + " traders, " + string(tl_job_frames) + " frames)");
    
    if (stored)
        scr_tl_hover_refresh(item);
    
    return 1;
}
