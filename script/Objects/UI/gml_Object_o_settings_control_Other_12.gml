event_inherited();
ini_open("settings.ini");

with (c_controls_bar)
{
    if (value != valuePrevious)
    {
        global.control_buttons[action_key][action_key_index] = value;
        global.control_buttons[action_key][action_key_index + 2] = valueIsMouse;
        ini_write_real("control", string(action_key) + "_" + string(action_key_index), value);
        ini_write_real("control", string(action_key) + "_" + string(action_key_index) + "_m", valueIsMouse);
    }
}

ini_close();
