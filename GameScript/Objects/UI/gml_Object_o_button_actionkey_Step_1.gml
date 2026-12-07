if (!global.consoleEnabled && !pressed)
{
    if (macroKey != -4 && scr_check_keyboard_pressed_array(macroKey))
    {
        var _isActivate = is_activate;
        var _checkVisible = checkVisible;
        var _checkCutscene = checkCutscene;
        var _checkCanPress = checkCanPress;
        
        if (actionKeyNoCheck)
        {
            is_activate = true;
            checkVisible = false;
            checkCutscene = false;
            checkCanPress = false;
        }
        
        if (event != -4 && checkActive(x, y))
        {
            actionKeyPressed = true;
            event_user(event);
            actionKeyPressed = false;
        }
        
        is_activate = _isActivate;
        checkVisible = _checkVisible;
        checkCutscene = _checkCutscene;
        checkCanPress = _checkCanPress;
    }
}
