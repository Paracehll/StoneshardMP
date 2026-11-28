depth = -11990;

if (state != -1)
{
    enterValue = mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_enter);
    cancelValue = mouse_check_button_pressed(mb_right) || keyboard_check_pressed(vk_backspace);
    inputValue = (mouse_wheel_down() - mouse_wheel_up()) + (keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left)) + (keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down));
    event_user(state);
}
