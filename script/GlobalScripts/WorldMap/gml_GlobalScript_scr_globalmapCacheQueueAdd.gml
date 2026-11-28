function scr_globalmapCacheQueueAdd(arg0)
{
    scr_globalmapCacheQueueRemove(arg0);
    ds_list_add(global.globalmapCacheQueueList, arg0);
    
    with (o_globalmapCacheQueueController)
        alarm[0] = delay;
}
