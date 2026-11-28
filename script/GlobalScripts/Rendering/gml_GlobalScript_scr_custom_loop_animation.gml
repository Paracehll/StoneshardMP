function scr_custom_loop_animation(arg0, arg1, arg2)
{
    image_speed = arg2;
    
    if (round(image_index) >= arg1)
        image_index = arg0;
}
