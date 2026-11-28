event_inherited();

if (sprite_index == s_cryptaltar)
{
    if (is_execute)
        scr_custom_loop_animation(13, 15, 0.5);
    
    if (image_index > 7)
    {
        with (light)
        {
            alpha = lerp(alpha, 0.3, 0.2);
            lumalpha = alpha;
            light_scale_x = 1 + alpha;
            light_scale_y = 1 + alpha;
        }
    }
}
