function scr_guiDebugMessage(arg0, arg1, arg2 = [])
{
    var _partsArrayLength = array_length(arg2);
    
    with (arg0)
    {
        var _parentName = "noone";
        var _baseParentName = "noone";
        var _visibleAreaParentName = "noone";
        
        if (guiParent != -4)
            _parentName = guiParent.guiName;
        
        if (guiBaseParent != -4)
            _baseParentName = guiBaseParent.guiName;
        
        if (guiVisibleAreaParent != -4)
            _visibleAreaParentName = guiVisibleAreaParent.guiName;
        
        var _message = "[GUI - " + arg1 + " - " + guiName + " - " + string(id) + "] BASE PARENT: " + _baseParentName + " | PARENT: " + _parentName + " | VISIBLE AREA PARENT: " + _visibleAreaParentName;
        
        for (var _i = 0; _i < _partsArrayLength; _i += 2)
            _message += (" | " + string(arg2[_i]) + ": " + string(arg2[_i + 1]));
        
        __show_debug_message(_message);
    }
}
