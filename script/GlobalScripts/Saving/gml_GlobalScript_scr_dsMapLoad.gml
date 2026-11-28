function scr_dsMapLoad(arg0, arg1, arg2 = "", arg3 = true)
{
    var _mapStringHash = "";
    var _mapString = "";
    var _map = -4;
    
    if (arg3)
        _mapStringHash = scr_bufferLoad(arg0, arg1);
    else
        _mapStringHash = scr_fileLoad(arg0, arg1);
    
    _mapString = scr_stringHashLoad(_mapStringHash, arg2);
    
    if (_mapString == "N/A")
    {
        _map = __dsDebuggerMapCreate();
    }
    else
    {
        _map = __dsDebuggerJsonDecode(_mapString);
        
        if (_map == -1)
        {
            show_error_message("JSON_DECODE ERROR", "Map couldn't be created!");
            _map = __dsDebuggerMapCreate();
        }
    }
    
    return _map;
}
