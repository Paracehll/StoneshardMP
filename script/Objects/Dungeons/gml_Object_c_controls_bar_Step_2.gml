if (visible && active)
{
    var _keyboardPressed = keyboard_check_pressed(vk_anykey);
    var _mousePressed = mouse_check_button_pressed(mb_any);
    
    if (_keyboardPressed || _mousePressed)
    {
        if (!keyboard_check_pressed(vk_escape) && !mouse_check_button_pressed(mb_left) && !mouse_check_button_pressed(mb_right))
        {
            var _keyPressed = 999999;
            var _keyIsMouse = false;
            
            if (_keyboardPressed)
            {
                _keyPressed = scr_controlActionKeyValidate(keyboard_key);
                _keyIsMouse = false;
            }
            else if (_mousePressed)
            {
                _keyPressed = scr_controlActionKeyValidate(mouse_lastbutton);
                _keyIsMouse = true;
            }
            
            valuePrevious = value;
            valuePreviousIsMouse = valueIsMouse;
            value = scr_controlActionKeyValidate(_keyPressed);
            valueIsMouse = _keyIsMouse;
            
            if (action_key != 9 && (value != valuePrevious || valueIsMouse != valuePreviousIsMouse))
            {
                with (c_controls_bar)
                {
                    if (action_key == 9 || id == other.id)
                        continue;
                    
                    if (value != 999999 && (value == _keyPressed && valueIsMouse == _keyIsMouse))
                    {
                        valuePrevious = value;
                        valuePreviousIsMouse = valueIsMouse;
                        value = 999999;
                        valueIsMouse = false;
                    }
                }
            }
        }
        
        active = false;
    }
}
else
{
    active = false;
}
