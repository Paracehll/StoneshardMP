function scr_slotExists(arg0)
{
    var _exists = false;
    
    if (arg0 != "N/A")
    {
        var _slotDirPath = scr_slotGetPath(arg0);
        
        if (os_type == os_linux)
            _exists = file_exists(_slotDirPath + "character.map");
        else
            _exists = directory_exists(_slotDirPath);
    }
    
    return _exists;
}
