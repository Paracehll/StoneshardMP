function scr_tl_job_next()
{
    if (tl_job_active)
        return true;
    
    if (!is_array(tl_job_queue))
        tl_job_queue = [];
    
    while (array_length(tl_job_queue) > 0)
    {
        var entry = tl_job_queue[0];
        var rest = [];
        var restCount = 0;
        var queueCount = array_length(tl_job_queue);
        
        for (var q = 1; q < queueCount; q++)
        {
            rest[restCount] = tl_job_queue[q];
            restCount++;
        }
        
        tl_job_queue = rest;
        
        if (!is_array(entry) || array_length(entry) < 6)
            continue;
        
        var item = entry[0];
        
        if (!instance_exists(item) || !scr_tl_hover_open(item))
            continue;
        
        tl_job_active = true;
        tl_job_item = item;
        tl_job_key = entry[1];
        tl_job_kind = entry[2];
        tl_job_comm = entry[3];
        tl_job_units = entry[4];
        tl_job_tags = entry[5];
        tl_job_rows = is_array(tl_hover_rows) ? tl_hover_rows : [];
        tl_job_gen = tl_rows_gen;
        tl_job_pos = 0;
        tl_job_best_price = -1;
        tl_job_best_row = -1;
        tl_job_any_price = -1;
        tl_job_any_row = -1;
        tl_job_time = 0;
        tl_job_frames = 0;
        return true;
    }
    
    return false;
}
