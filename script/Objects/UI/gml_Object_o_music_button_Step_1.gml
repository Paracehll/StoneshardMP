if (!global.consoleEnabled)
{
    if (action_key_pressed)
    {
        if (keyboard_check_released(action_key))
        {
            action_key_pressed = false;
            scr_guiInteractiveEventPerform(id, 4);
        }
    }
    else if (!pressed && keyboard_check_pressed(action_key))
    {
        scr_guiInteractiveEventPerform(id, 2);
        action_key_pressed = true;
    }
}
