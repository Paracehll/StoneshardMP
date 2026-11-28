function scr_globalmapCacheDestroy()
{
    var _timer = get_timer();
    scr_globalmapCacheRemove("cache");
    scr_globalmapCacheQueueRemove("cache");
    global.globalmapCacheMap = __dsDebuggerMapDestroy(global.globalmapCacheMap);
    global.globalmapCacheQueueList = __dsDebuggerListDestroy(global.globalmapCacheQueueList);
    instance_destroy(o_globalmapCacheQueueController);
    __show_debug_message("CACHE DESTROY TIME: " + string(get_timer() - _timer));
}
