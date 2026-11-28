function scr_enterMarkerExists(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _markersList = scr_globaltile_get("enterMarkersList", arg1, arg2);
    var _exists = false;
    
    if (_markersList != -4)
        _exists = ds_list_find_index(_markersList, arg0) != -1;
    
    return _exists;
}
