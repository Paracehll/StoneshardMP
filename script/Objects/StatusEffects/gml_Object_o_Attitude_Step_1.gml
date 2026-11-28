event_inherited();

if (!global.consoleEnabled)
{
    if (!is_action && !on_panel)
    {
        if (control_button != -4)
        {
            if (scr_check_keyboard_pressed_array(control_button))
            {
                var _is_draw = is_draw;
                is_draw = true;
                scr_guiInteractiveEventPerform(id, 4);
                is_draw = _is_draw;
            }
        }
    }
}

is_action = false;
