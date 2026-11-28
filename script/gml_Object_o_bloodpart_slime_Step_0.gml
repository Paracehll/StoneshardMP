if (!is_animation_end)
{
    if (speed <= 3)
    {
        if (alarm[1] <= 0)
            alarm[1] = room_speed * 2;
        
        if (!scr_is_ground(x, y))
        {
            sprite_index = s_blood_insectoid_onwater;
            image_speed = 0.6;
            x -= 0.25;
            image_xscale = 1;
            image_yscale = image_xscale;
            depth = -y + 40;
            image_angle = 0;
            speed = 0;
            gravity = 0;
            
            if (image_index >= (image_number - 1.3))
                instance_destroy();
        }
        else
        {
            speed = 0;
            gravity = 0;
            image_angle = 0;
            depth = -2;
            sprite_index = s_bloodpart_slime_onfloor;
            image_index = index;
            image_alpha = 0.6;
            image_speed = 0;
            image_xscale = (1 - diss) * rotation_x;
            image_yscale = image_xscale * rotation_y;
            diss /= 1.2;
            
            if (!transform)
            {
                if (scr_chance_value(50))
                    instance_destroy();
            }
            
            transform = 1;
        }
    }
    else
    {
        depth = -y;
        hspeed /= 1.1;
        image_angle = direction;
    }
}

var _wall = instance_place(x, y, o_wall_parent);

if (_wall)
{
    if (speed > 0)
    {
        if (!_wall.edge_draw)
        {
            x = xprevious;
            speed /= 2;
        }
    }
}
