event_inherited();

if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space))
{
    if (par_event == 0)
        event_user(0);
}
