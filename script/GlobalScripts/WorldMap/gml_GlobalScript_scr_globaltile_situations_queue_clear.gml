function scr_globaltile_situations_queue_clear(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _situationsDataMap = scr_globaltile_get("situationsDataMap", arg0, arg1, -1, global.globaltile_lookup_save);
    
    if (_situationsDataMap != -1)
        __dsDebuggerListClear(ds_map_find_value(_situationsDataMap, "queueList"));
}
