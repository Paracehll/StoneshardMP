function scr_fishing_rod_create(arg0, arg1, arg2, arg3)
{
    var _fishing = 
    {
        point_x: arg0,
        point_y: arg1,
        animation: 0,
        animation_speed: 0.05,
        is_animation_start: true,
        active: false,
        to_x: arg2,
        to_y: arg3,
        from_x: arg0,
        from_y: arg1,
        rope: -4,
        fly_amplitude: 16,
        fly_amplitude_factor: 0.8,
        fly_amplitude_min: 32,
        seg_width: 2,
        seg_len: 4,
        seg_count_factor: 0.3
    };
    return _fishing;
}

function scr_fishing_rod_click(arg0, arg1, arg2)
{
    if (!arg0.active)
        scr_fishing_rod_start(arg0, arg1, arg2);
    else
        scr_fishing_rod_end(arg0);
}

function scr_fishing_rod_start(arg0, arg1, arg2)
{
    with (arg0)
    {
        animation = 0;
        active = true;
        to_x = arg1;
        to_y = arg2;
        is_animation_start = true;
    }
}

function scr_fishing_rod_end(arg0)
{
    with (arg0)
    {
        if (active && is_animation_start)
            is_animation_start = false;
    }
}

function scr_fishing_rod_update(arg0)
{
    if (!arg0.active)
        exit;
    
    with (arg0)
    {
        if (rope == -4)
        {
            var _distance = point_distance(from_x, from_y, to_x, to_y);
            var _count = _distance * (1 / seg_len) * seg_count_factor;
            fly_amplitude = _distance * fly_amplitude_factor;
            fly_amplitude = max(fly_amplitude_min, fly_amplitude);
            _count = max(1, round(_count));
            rope = scr_rope_create(from_x, from_y, _count, seg_len);
            rope.gravity = max(2 - (_distance / 400), 0.1);
        }
        
        if (is_animation_start)
        {
            animation = min(1, animation + animation_speed);
            point_x = lerp(from_x, to_x, animation);
            point_y = lerp(from_y, to_y, animation) - (sin(animation * pi) * fly_amplitude);
        }
        else
        {
            animation = max(0, animation - animation_speed);
            point_x = lerp(from_x, to_x, animation);
            point_y = lerp(from_y, to_y, animation);
            
            if (animation <= 0)
            {
                active = false;
                rope = -4;
            }
        }
        
        if (active)
        {
            rope.point_start.is_fixed = true;
            rope.point_start.x = from_x;
            rope.point_start.y = from_y;
            rope.point_end.is_fixed = true;
            rope.point_end.x = point_x;
            rope.point_end.y = point_y;
            scr_rope_update(rope);
        }
    }
}

function scr_fishing_rod_draw(arg0)
{
    with (arg0)
        scr_rope_draw(rope, seg_width);
}
