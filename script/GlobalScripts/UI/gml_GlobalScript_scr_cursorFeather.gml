function scr_cursorFeather(arg0)
{
    var _guiX = device_mouse_x_to_gui(0);
    var _guiY = device_mouse_y_to_gui(0);
    var _scale = global.cursorScale;
    draw_sprite_ext(arg0, 0, _guiX + (25 * _scale), _guiY, _scale, _scale, 0, c_white, 1);
    
    if (instance_exists(o_floor_target) && o_floor_target.cursorFeatherButtonVisible)
    {
        var _currentButtonsArray = global.control_buttons[22];
        var _currentButton = scr_actionsLogGetSymbol("openRoundBracket") + scr_keycode_strings(_currentButtonsArray[0], _currentButtonsArray[2]) + scr_actionsLogGetSymbol("closeRoundBracket");
        
        if (global.ammocount == 1)
            scr_drawText(_guiX + (25 * _scale), _guiY + (20 * _scale), _currentButton + " # " + string(o_floor_target.ammo_stack), 16777215, 0, 0, global.f_dmg, 0.5 * _scale);
        else
            scr_drawText(_guiX + (25 * _scale), _guiY + (20 * _scale), _currentButton, 16777215, 0, 0, global.f_dmg, 0.5 * _scale);
    }
}
