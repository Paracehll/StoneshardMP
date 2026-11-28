function scr_slotSaveGetDirName(arg0, arg1)
{
    var _saveDirName = "N/A";
    
    switch (arg0)
    {
        case 0:
            _saveDirName = "save_" + string(arg1);
            break;
        
        case 1:
            _saveDirName = "autosave_" + string(arg1);
            break;
        
        case 2:
            _saveDirName = "exitsave_" + string(arg1);
            break;
    }
    
    return _saveDirName;
}
