function scr_globalmapCacheQueueRemove(arg0)
{
    var _queueListSize = ds_list_size(global.globalmapCacheQueueList);
    var _i = 0;
    
    repeat (_queueListSize)
    {
        var _queueKey = ds_list_find_value(global.globalmapCacheQueueList, _i);
        
        if (string_count(arg0, _queueKey) > 0)
            ds_list_delete(global.globalmapCacheQueueList, _i);
        else
            _i++;
    }
    
    if (ds_list_size(global.globalmapCacheQueueList) == 0)
    {
        with (o_globalmapCacheQueueController)
            alarm[0] = -1;
    }
}
