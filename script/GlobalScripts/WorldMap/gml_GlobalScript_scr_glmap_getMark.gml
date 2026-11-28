function scr_glmap_getMark(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _markKey = scr_glmap_getMarkKey(arg0, arg1);
    var _mark = -1;
    
    if (_markKey != "N/A")
        _mark = __asset_get_index("s_glmap_mark_" + _markKey);
    
    return _mark;
}
