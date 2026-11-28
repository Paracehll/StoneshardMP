function scr_slotGetPath(arg0)
{
    var _slotDirPath = "N/A";
    
    if (arg0 != "N/A")
        _slotDirPath = working_directory + "characters_v1" + "/" + arg0 + "/";
    
    return _slotDirPath;
}
