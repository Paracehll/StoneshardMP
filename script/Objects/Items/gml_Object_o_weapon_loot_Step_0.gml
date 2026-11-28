event_inherited();
image_angle += power(speed, 2);
x = lerp(x, targ_x, 0.1);
yy = lerp(yy, targ_y, 0.1);

if (gravity > 0 && y > targ_y && vspeed > 0)
{
    y = targ_y;
    speed = 0;
    event_user(4);
    gravity = 0;
    image_angle = inde_image_angle;
    var snd = scr_audio_play_at(drop_gui_sound);
    audio_sound_gain(snd, 0.7, 0);
    scr_lootTileSpecialEventProcessor();
    
    if (ystart != y)
    {
        if (!scr_is_ground(x, y))
        {
            var xx = x + 13 + random_range(6.5, -6.5);
            var yyy = y;
            part_particles_create(global.main_part, xx, yyy, global.whitepart, 6);
        }
    }
}

grid_x = x div 26;
grid_y = y div 26;
