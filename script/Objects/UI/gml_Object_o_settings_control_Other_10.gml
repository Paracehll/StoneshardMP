event_inherited();

with (guiParent)
{
    scr_guiContainerSpaceUpdate(rightContainer, 5, 5, 5, 5);
    scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 5);
    var _controlsDataArray = [[ds_list_find_value(global.control_buttons_text, 1), 0], [ds_list_find_value(global.control_buttons_text, 2), 1], [ds_list_find_value(global.control_buttons_text, 3), 2], [ds_list_find_value(global.control_buttons_text, 4), 3], [ds_list_find_value(global.control_buttons_text, 6), 4], [ds_list_find_value(global.control_buttons_text, 5), 5], [ds_list_find_value(global.control_buttons_text, 8), 6], [ds_list_find_value(global.control_buttons_text, 7), 7], [ds_list_find_value(global.control_buttons_text, 9), 8], [ds_list_find_value(global.control_buttons_text, 10), 10], [ds_list_find_value(global.control_buttons_text, 11), 11], [ds_list_find_value(global.control_buttons_text, 12), 12], [ds_list_find_value(global.control_buttons_text, 13), 15], [ds_list_find_value(global.control_buttons_text, 14), 13], [ds_list_find_value(global.control_buttons_text, 15), 16], [ds_list_find_value(global.control_buttons_text, 16), 17], [ds_list_find_value(global.control_buttons_text, 17), 14], [ds_list_find_value(global.control_buttons_text, 18), 9], [ds_list_find_value(global.control_buttons_text, 19), 18], [ds_list_find_value(global.control_buttons_text, 20), 20], [ds_list_find_value(global.control_buttons_text, 21), 21], [ds_list_find_value(global.control_buttons_text, 22), 22], [ds_list_find_value(global.control_buttons_text, 23), 23], [ds_list_find_value(global.control_buttons_text, 24), 24], [ds_list_find_value(global.control_buttons_text, 25), 25]];
    var _controlsDataArrayLength = array_length(_controlsDataArray);
    
    for (var _i = 0; _i < _controlsDataArrayLength; _i++)
    {
        var _container = scr_guiCreateContainer(rightContainer, 85, depth);
        scr_guiSizeUpdate(_container, rightContainerWidth, 20);
        scr_guiCreateText(_container, depth - 1, 0, 6, _controlsDataArray[_i][0], make_colour_rgb(149, 121, 106));
        
        with (scr_guiCreateInteractive(_container, 6830, depth - 1, 111, 0, scrollbarMask))
        {
            action_key = _controlsDataArray[_i][1];
            action_key_index = 0;
            value = global.control_buttons[action_key][action_key_index];
            valueIsMouse = global.control_buttons[action_key][action_key_index + 2];
            valuePrevious = value;
            valuePreviousIsMouse = valueIsMouse;
            scr_guiSizeUpdate(id, sprite_width, sprite_height);
        }
        
        with (scr_guiCreateInteractive(_container, 6830, depth - 1, 208, 0, scrollbarMask))
        {
            action_key = _controlsDataArray[_i][1];
            action_key_index = 1;
            value = global.control_buttons[action_key][action_key_index];
            valueIsMouse = global.control_buttons[action_key][action_key_index + 2];
            valuePrevious = value;
            valuePreviousIsMouse = valueIsMouse;
            scr_guiSizeUpdate(id, sprite_width, sprite_height);
        }
    }
}
