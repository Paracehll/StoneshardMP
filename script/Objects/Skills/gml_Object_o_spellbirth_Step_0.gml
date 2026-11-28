if (instance_exists(owner))
{
    x = owner.draw_x;
    y = owner.draw_y;
    
    if (!always_visible)
    {
        visible = owner.visible;
        
        if (!is_visible(owner))
        {
            image_speed = 100;
            cast_frame = 0;
        }
    }
}

if (image_index >= (cast_frame + 0.5))
    event_user(0);

alpha = lerp(alpha, 0, 0.1);
lumalpha = lerp(lumalpha, 0, 0.1);
