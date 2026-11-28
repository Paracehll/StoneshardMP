function scr_enterMarkerAdd(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _markersList = scr_globaltile_get("enterMarkersList", arg1, arg2);
    
    if (_markersList == -4)
    {
        _markersList = __dsDebuggerListCreate();
        scr_globaltile_set_list("enterMarkersList", _markersList, arg1, arg2);
    }
    
    ds_list_add(_markersList, arg0);
}
