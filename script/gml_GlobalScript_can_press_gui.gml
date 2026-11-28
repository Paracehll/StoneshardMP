function can_press_gui(arg0 = id, arg1 = 4018, arg2 = global.guiMouseX, arg3 = global.guiMouseY, arg4 = global.guiInteractiveExcludedObjectsList, arg5 = true, arg6 = true)
{
    var _canPress = false;
    
    with (arg0)
        _canPress = can_select_gui(id, arg5, arg6) && scr_isNearestInstanceDepth(id, arg1, arg2, arg3, arg4);
    
    return _canPress;
}

function can_select_gui(arg0 = id, arg1 = true, arg2 = true)
{
    var _canSelect = false;
    
    with (arg0)
        _canSelect = !global.scrollbar_drag && (!global.inv_select || !arg1) && (!global.skill_select || !arg2);
    
    return _canSelect;
}
