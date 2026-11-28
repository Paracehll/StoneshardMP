function scr_tl_job_start(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var item = arg0;
    
    if (tl_job_active && tl_job_item == item && tl_job_key == arg1 && tl_job_gen == tl_rows_gen)
        return 0;
    
    if (tl_job_active && tl_job_item == item)
    {
        tl_job_active = false;
        tl_job_rows = [];
        tl_job_tags = -1;
    }
    
    if (!is_array(tl_job_queue))
        tl_job_queue = [];
    
    var entry = [item, arg1, arg2, arg3, arg4, arg5];
    var queueCount = array_length(tl_job_queue);
    var placed = false;
    
    for (var q = 0; q < queueCount; q++)
    {
        var old = tl_job_queue[q];
        
        if (is_array(old) && array_length(old) >= 1 && old[0] == item)
        {
            tl_job_queue[q] = entry;
            placed = true;
            break;
        }
    }
    
    if (!placed)
    {
        if (queueCount >= 6)
        {
            var rest = [];
            
            for (var r = 1; r < queueCount; r++)
                rest[r - 1] = tl_job_queue[r];
            
            tl_job_queue = rest;
            queueCount = array_length(tl_job_queue);
        }
        
        tl_job_queue[queueCount] = entry;
    }
    
    return 1;
}
