function scr_slotSaveDataMapSave(arg0, arg1, arg2)
{
    var _saveDirPath = scr_slotSaveGetPath(arg0, arg1);
    var _salt = scr_slotSaveGetSalt(arg0, arg1);
    scr_dsMapSave(_saveDirPath, "data.sav", arg2, _salt, 1);
}
