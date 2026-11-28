function scr_enterMarkerDelete(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _markersList = scr_globaltile_get("enterMarkersList", arg1, arg2);
    
    if (_markersList != -4)
    {
        var _index = ds_list_find_index(_markersList, arg0);
        
        if (_index != -1)
            ds_list_delete(_markersList, _index);
    }
}
