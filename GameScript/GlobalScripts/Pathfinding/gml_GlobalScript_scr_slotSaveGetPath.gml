function scr_slotSaveGetPath(arg0, arg1)
{
    var _saveDirPath = "N/A";
    
    if (arg0 != "N/A" && arg1 != "N/A")
        _saveDirPath = scr_slotGetPath(arg0) + arg1 + "/";
    
    return _saveDirPath;
}
