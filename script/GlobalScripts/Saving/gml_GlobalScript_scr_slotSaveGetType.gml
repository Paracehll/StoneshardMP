function scr_slotSaveGetType(arg0)
{
    var _saveDirNameNoIndex = string_copy(arg0, 1, string_pos("_", arg0) - 1);
    var _type = -4;
    
    switch (_saveDirNameNoIndex)
    {
        case "save":
            _type = 0;
            break;
        
        case "autosave":
            _type = 1;
            break;
        
        case "exitsave":
            _type = 2;
            break;
    }
    
    return _type;
}
