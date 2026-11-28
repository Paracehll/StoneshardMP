if (keyboard_check_pressed(vk_space))
{
    if (alarm[0] == -1)
    {
        __show_debug_message("START TEST");
        alarm[0] = room_speed * 2;
    }
    else
    {
        __show_debug_message("END TEST");
        alarm[0] = -1;
    }
}
