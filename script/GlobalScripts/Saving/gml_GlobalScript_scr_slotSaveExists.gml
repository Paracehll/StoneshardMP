function scr_slotSaveExists(arg0, arg1)
{
    var _exists = false;
    
    if (arg0 != "N/A" && arg1 != "N/A")
    {
        var _saveDirPath = scr_slotSaveGetPath(arg0, arg1);
        
        if (os_type == os_linux)
            _exists = file_exists(_saveDirPath + "save.map");
        else
            _exists = directory_exists(_saveDirPath);
    }
    
    return _exists;
}
