if (visible && is_activate)
{
    var _isTheOnlyOption = instance_number(object_index) == 1;
    var _keyboardNumberPressed = keyboard_check_pressed(ord(string(number)));
    var _enterSpacePressed = _isTheOnlyOption && (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space));
    
    if (!_keyboardNumberPressed && keyboard_check_pressed(vk_anykey) && _isTheOnlyOption)
    {
        var _optionKey = scr_dialogue_fragment_strip_hash(func);
        
        for (var i = 1; i <= 9; i++)
        {
            if (keyboard_check_pressed(ord(i)))
            {
                _keyboardNumberPressed = true;
                break;
            }
        }
    }
    
    if (_keyboardNumberPressed || _enterSpacePressed)
        event_perform(ev_mouse, ev_left_press);
}

textAlpha = scr_approach(textAlpha, 1, 0.2);
image_alpha = 0.1 * textAlpha;
