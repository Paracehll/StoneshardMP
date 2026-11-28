function scr_globaltile_reputation_log(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_globaltile_reputation_log"))
    {
        if (global.__smh_scr_globaltile_reputation_log)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_reputation_log", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = global.playerGridX;
    
    if (arg2 == undefined)
        arg2 = global.playerGridY;
    
    if (0 || global.playerGridX == -4)
    {
        arg0 = __dsDebuggerMapDestroy(arg0);
        exit;
    }
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg1, arg2);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    var _reputationLogList = scr_globaltile_get("reputationLogList", _ownerX, _ownerY);
    
    if (_reputationLogList == -4)
    {
        _reputationLogList = __dsDebuggerListCreate();
        scr_globaltile_set_list("reputationLogList", _reputationLogList, _ownerX, _ownerY);
    }
    
    var _reputationLogListSize = ds_list_size(_reputationLogList);
    
    if (_reputationLogListSize > 0)
    {
        var _logDataMapPrevious = ds_list_find_value(_reputationLogList, _reputationLogListSize - 1);
        
        if (ds_map_find_value(arg0, "type") == ds_map_find_value(_logDataMapPrevious, "type") && ds_map_find_value(arg0, "locationTitleKey") == ds_map_find_value(_logDataMapPrevious, "locationTitleKey") && ds_map_find_value(arg0, "questKey") == ds_map_find_value(_logDataMapPrevious, "questKey") && ds_map_find_value(arg0, "contractIndex") == ds_map_find_value(_logDataMapPrevious, "contractIndex"))
        {
            ds_map_set(arg0, "reputation", ds_map_find_value(arg0, "reputation") + ds_map_find_value(_logDataMapPrevious, "reputation"));
            _logDataMapPrevious = __dsDebuggerMapDestroy(_logDataMapPrevious);
            ds_list_delete(_reputationLogList, _reputationLogListSize - 1);
            _reputationLogListSize--;
        }
    }
    
    if (_reputationLogListSize == 10)
    {
        __dsDebuggerMapDestroy(ds_list_find_value(_reputationLogList, 0));
        ds_list_delete(_reputationLogList, 0);
        _reputationLogListSize--;
    }
    
    ds_list_add(_reputationLogList, arg0);
    ds_list_mark_as_map(_reputationLogList, _reputationLogListSize);
}
