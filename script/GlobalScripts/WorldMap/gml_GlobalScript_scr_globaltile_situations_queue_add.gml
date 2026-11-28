function scr_globaltile_situations_queue_add(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
    {
        arg0 = __dsDebuggerMapDestroy(arg0);
        exit;
    }
    
    var _situationsDataMap = scr_globaltile_get("situationsDataMap", arg1, arg2, -1, global.globaltile_lookup_save);
    
    if (_situationsDataMap == -1)
        _situationsDataMap = scr_globaltile_situations_init(arg1, arg2);
    
    var _queueList = ds_map_find_value(_situationsDataMap, "queueList");
    ds_list_add(_queueList, arg0);
    ds_list_mark_as_map(_queueList, ds_list_size(_queueList) - 1);
}
