function scr_slotIsPrologue(arg0)
{
    var _prologue = false;
    var _slotMap = scr_slotMapLoad(arg0);
    
    if (_slotMap != -4)
    {
        _prologue = ds_map_find_value(_slotMap, "prologue");
        _slotMap = __dsDebuggerMapDestroy(_slotMap);
    }
    
    return _prologue;
}
