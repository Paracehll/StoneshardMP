if (instance_exists(target))
{
    x = target.draw_x;
    y = target.draw_y;
}

if (sprite_index == s_stonearmor_body_end_nodmg || sprite_index == s_stonearmor_2handbody_end_nodmg)
{
    if (image_index > 6)
    {
        if (!is_execute)
        {
            is_execute = true;
            
            repeat (random_range(3, 5))
            {
                with (instance_create_depth(x, y, 0, o_boulder_toss_part))
                {
                    direction = random(360);
                    speed = 1;
                    sprite_index = __asset_get_index("s_boulder_part" + string(irandom_range(10, 18)));
                }
            }
        }
    }
}

if (!is_execute)
{
    if (sprite_index == s_stonearmor_body_end || sprite_index == s_stonearmor_2handbody_end)
    {
        repeat (irandom_range(7, 12))
        {
            with (instance_create_depth(x, y, 0, o_boulder_toss_part))
            {
                direction = other.direction + random_range(-60, 60);
                speed = 5 + random(10);
                sprite_index = __asset_get_index("s_boulder_part" + string(irandom_range(10, 18)));
            }
            
            with (instance_create_depth(x, y, 0, o_geomanty_light_particle))
            {
                direction = random_range(0, 360);
                speed = 8 + random(15);
            }
        }
        
        is_execute = true;
    }
}
