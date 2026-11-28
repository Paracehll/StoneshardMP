if (!instance_exists(o_menuTransition))
{
    if (keyboard_check_pressed(vk_anykey) || mouse_check_button_pressed(mb_any))
        instance_destroy();
}
