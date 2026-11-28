function scr_slotIsPermadeath(arg0)
{
    var _permadeath = false;
    var _slotMap = scr_slotMapLoad(arg0);
    
    if (_slotMap != -4)
    {
        _permadeath = ds_map_find_value(_slotMap, "permadeath");
        _slotMap = __dsDebuggerMapDestroy(_slotMap);
    }
    
    return _permadeath;
}
