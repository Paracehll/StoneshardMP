if (drag)
{
    if (scr_check_keyboard_released_array(25))
        scr_guiInteractiveEventPerform(id, 34);
}
else if (enter && scr_check_keyboard_pressed_array(25))
{
    scr_guiInteractiveEventPerform(id, 14);
}

if (enter && !drag && !edge)
{
    var _keyboardX = keyboard_check(vk_right) - keyboard_check(vk_left);
    var _keyboardY = keyboard_check(vk_down) - keyboard_check(vk_up);
    var _keyboardScale = keyboard_check(vk_pageup) - keyboard_check(vk_pagedown);
    
    if (_keyboardX != 0 || _keyboardY != 0 || _keyboardScale != 0)
    {
        with (guiParent)
        {
            if (_keyboardX != 0 || _keyboardY != 0)
            {
                mapOffsetNextX += (_keyboardX * 5);
                mapOffsetNextY += (_keyboardY * 5);
                mapOffsetSpeed = 0.2;
            }
            else
            {
                mapScaleNext += (0.1 * _keyboardScale);
                mapScaleSpeed = 0.2;
                mapScaleMouseX = guiVisibleAreaWidth / 2;
                mapScaleMouseY = guiVisibleAreaHeight / 2;
            }
            
            mapTargetGridX = -4;
            mapTargetGridY = -4;
        }
    }
}
