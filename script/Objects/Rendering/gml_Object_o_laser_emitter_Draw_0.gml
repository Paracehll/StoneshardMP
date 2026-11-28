image_alpha = image_speed;

if (image_index > 0)
    draw_self();

if (instance_exists(o_player))
{
    if (image_index > 11 && image_index < 12)
    {
        if (!instance_exists(o_laser_bolt))
        {
            with (instance_create_depth(x, y, 0, o_laser_bolt))
            {
                if (!audio_is_playing(snd_prologue_statue_cast_left))
                    scr_audio_play_at(1906);
                
                speed = 20;
                direction = point_direction(x, y, o_player.x, o_player.y);
            }
        }
    }
}

if (image_index < 16)
    alpha = image_index / 16;
else
    alpha = lerp(alpha, 0, 0.1);
