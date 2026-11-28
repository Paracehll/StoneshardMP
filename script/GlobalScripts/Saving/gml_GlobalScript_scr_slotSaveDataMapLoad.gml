function scr_slotSaveDataMapLoad(arg0, arg1)
{
    var _saveDataMap = -4;
    
    if (scr_slotSaveExists(arg0, arg1))
    {
        var _saveDirPath = scr_slotSaveGetPath(arg0, arg1);
        var _salt = scr_slotSaveGetSalt(arg0, arg1);
        _saveDataMap = scr_dsMapLoad(_saveDirPath, "data.sav", _salt, 1);
    }
    
    return _saveDataMap;
}
