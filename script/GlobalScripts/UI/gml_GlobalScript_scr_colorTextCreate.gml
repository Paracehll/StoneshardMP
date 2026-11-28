function scr_colorTextCreate(arg0, arg1, arg2 = 16777215, arg3 = 100, arg4 = 0.5, arg5 = global.f_dmg, arg6 = global.colorTextMap)
{
    if (!is_string(arg1))
        arg1 = string(arg1);
    
    if (!string_length(string_trim(arg1)))
        arg1 = "N/A";
    
    __dsDebuggerMapClear(arg0);
    var _array = -1;
    arg1 = scr_colorTextStringPrepare(arg1, arg3, arg4, arg5);
    _array = scr_colorTextStringToArray(arg1, arg2, arg6);
    scr_colorTextCalculatePositions(arg0, _array, arg3, arg4, arg5);
}
