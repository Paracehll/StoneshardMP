if (image_index > 2 && image_index < 6)
{
    alpha = image_index / 22;
    lumalpha = alpha;
}

if (image_index > 6)
{
    event_inherited();
    
    if (!is_execute)
    {
        if (visible)
            instance_create_depth(x, y, 0, o_explosion_hole);
        
        scr_camera_shake(random_range(2, 3));
        
        with (instance_create_depth(x, y, 0, o_boulder_toss_part))
        {
            direction = random_range(0, 360);
            speed = 7 + random(13);
            sprite_index = __asset_get_index("s_boulder_part" + string(irandom_range(10, 18)));
        }
        
        with (instance_create_depth(x, y, 0, o_geomanty_light_particle))
        {
            direction = random_range(0, 360);
            speed = 8 + random(15);
        }
        
        is_execute = true;
    }
    
    alpha /= 1.1;
    lumalpha /= 1.1;
}
