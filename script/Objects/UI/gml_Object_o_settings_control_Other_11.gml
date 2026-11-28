event_inherited();
ini_open("settings.ini");
ini_section_delete("control");
ini_close();
event_user(3);

with (c_controls_bar)
{
    value = global.control_buttons[action_key][action_key_index];
    valueIsMouse = global.control_buttons[action_key][action_key_index + 2];
    valuePrevious = value;
    valuePreviousIsMouse = valueIsMouse;
}
