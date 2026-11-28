function scr_globaltile_situations_queue_get(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return [];
    
    var _array = [];
    var _situationsDataMap = scr_globaltile_get("situationsDataMap", arg0, arg1, -1);
    
    if (_situationsDataMap != -1)
    {
        var _queueSituationsList = ds_map_find_value(_situationsDataMap, "queueList");
        var _queueSituationsListSize = ds_list_size(_queueSituationsList);
        
        for (var _i = 0; _i < _queueSituationsListSize; _i++)
            array_push(_array, ds_map_find_value(ds_list_find_value(_queueSituationsList, _i), "key"));
    }
    
    return _array;
}
