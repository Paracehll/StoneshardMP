function scr_guiInteractiveStateExists(arg0, arg1)
{
    var _exists = false;
    
    with (arg0)
        _exists = ds_list_find_index(guiInteractiveStatesList, arg1) != -1;
    
    return _exists;
}
