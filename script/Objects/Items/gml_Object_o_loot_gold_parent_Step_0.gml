event_inherited();

if (stack < 4)
    image_index = stack - 1;
else if (stack < 60)
    image_index = 3 + ((stack * (image_number - 4)) / 50);
else
    image_index = image_number - 1;

x = lerp(x, targ_x, 0.1);
yy = lerp(yy, targ_y, 0.1);

if (gravity > 0 && y > targ_y && abs(yy - targ_y) < 3)
{
    y = targ_y;
    speed = 0;
    draw_sprite_index = true;
    gravity = 0;
    scr_audio_play_at(drop_gui_sound);
}
