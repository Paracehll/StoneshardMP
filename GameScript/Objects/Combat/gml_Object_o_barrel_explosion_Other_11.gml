if (o_controller.turns > turn)
{
    alarm[1] = 5;
    grid_x = x div 26;
    grid_y = y div 26;
    
    repeat ((2 + random(3)) * 3)
    {
        with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
        {
            speed = 2 + random(5);
            direction = random_range(45, 145);
        }
    }
    
    if (scr_chance_value(60))
    {
        repeat ((2 + irandom(3)) * 3)
        {
            with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
            {
                speed = 3 + random(6);
                direction = random_range(35, 55);
                image_xscale *= (1 + (random(10) / 10));
                image_yscale = image_xscale;
            }
        }
    }
    
    if (scr_chance_value(60))
    {
        repeat ((2 + irandom(3)) * 3)
        {
            with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
            {
                speed = 3 + random(6);
                direction = random_range(135, 155);
                image_xscale *= (1 + (random(10) / 10));
                image_yscale = image_xscale;
            }
        }
    }
}
