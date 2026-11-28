event_inherited();

if (instance_exists(o_b_electric))
{
    if (sprite_index == s_lighting_enchansment_startcast)
    {
        if (i_index >= (image_number - 1) && birthdraw)
            birthdraw = false;
    }
    
    with (light)
    {
        light_scale_x = 1 + (0.02 * cos(current_time / 100));
        
        if (!o_inv_right_hand.children && !o_inv_left_hand.children)
            light_scale_x = 0;
        
        light_scale_y = light_scale_x;
    }
}
else
{
    instance_destroy();
}
