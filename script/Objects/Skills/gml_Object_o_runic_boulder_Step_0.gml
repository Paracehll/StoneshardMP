event_inherited();

if (image_speed)
{
    scr_camera_shake(random_range(0, 2));
    
    if (sprite_index == s_boulder_spawn)
    {
        if (scr_chance_value(27))
            scr_dust_emition(irandom(25) + 12, 1, 270, 180, x + random_range(-20, 15), y + random_range(-15, 20));
    }
}

if (HP <= 0)
    event_user(3);
