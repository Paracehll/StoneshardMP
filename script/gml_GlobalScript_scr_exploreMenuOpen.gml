function scr_exploreMenuOpen(arg0)
{
    scr_exploreMenuClose();
    var _unitExists = false;
    
    with (arg0)
        _unitExists = !is_delete;
    
    if (_unitExists)
    {
        with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4739))
        {
            unit = arg0;
            event_user(0);
        }
    }
}
