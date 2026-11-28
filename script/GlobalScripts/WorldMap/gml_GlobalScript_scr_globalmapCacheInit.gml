function scr_globalmapCacheInit()
{
    global.globalmapCacheMap = __dsDebuggerMapCreate();
    global.globalmapCacheQueueList = __dsDebuggerListCreate();
    instance_create_depth(-50, -50, 0, o_globalmapCacheQueueController);
}
