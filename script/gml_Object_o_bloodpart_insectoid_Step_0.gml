if (!is_animation_end)
{
    if (speed <= 3)
    {
        if (alarm[1] <= 0)
            alarm[1] = room_speed * 2;
        
        if (!scr_is_ground(x, y))
        {
            if (sprite_index != s_blood_insectoid_onwater)
            {
                sprite_index = s_blood_insectoid_onwater;
                scr_set_lt();
            }
            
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
            if (scr_chance_value(30))
            {
                if (!position_meeting(x, y, o_acidfx))
                    instance_create_depth(x, y, 0, o_acidfx);
            }
            
            instance_destroy();
        }
    }
    else
    {
        depth = -y;
        hspeed /= 1.15;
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
