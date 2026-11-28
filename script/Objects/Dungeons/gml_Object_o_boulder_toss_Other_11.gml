is_created = true;
scr_audio_play_at(choose(2026, 2027));
var _x = x;
var _y = y;

if (instance_exists(target))
{
    _x = target.x;
    _y = target.y;
}

with (scr_skill_create_impact(_x + irandom_range(6, -6), _y + irandom_range(6, -6), 1528))
    image_angle = random_range(-10, 10);

repeat (10 + random(20))
    scr_dust_emition(irandom(10) + 5, 3, direction, 20, x + random_range(-20, 15), y + random_range(-15, 20));

repeat (14)
{
    with (instance_create_depth(x, y, 0, o_boulder_toss_part))
    {
        direction = other.direction + random_range(-60, 60);
        speed = 5 + random(10);
        sprite_index = __asset_get_index("s_boulder_part" + string(irandom_range(1, 18)));
    }
    
    with (instance_create_depth(x, y, 0, o_geomanty_light_particle))
    {
        direction = random_range(0, 360);
        speed = 8 + random(15);
    }
}

scr_camera_shake(random_range(5, 7));
