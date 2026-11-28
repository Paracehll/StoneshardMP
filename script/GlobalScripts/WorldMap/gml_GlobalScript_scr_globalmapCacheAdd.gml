function scr_globalmapCacheAdd(arg0, arg1, arg2, arg3, arg4, arg5)
{
    scr_globalmapCacheRemove(arg0);
    ds_map_set(global.globalmapCacheMap, arg0, scr_globalmapCacheGenerateData(arg0, arg1, 0, arg2, arg3, arg4, arg5));
    scr_globalmapCacheQueueAdd(arg0);
}
