depth = -y + 20;
image_speed = 1;

with (100251)
    image_xscale = 1;

with (instance_create_depth(x, y - 26, 0, o_spotlight))
{
    blend = make_color_rgb(246, 0, 255);
    alpha = 1;
    other.light = id;
    image_xscale = 0;
}

audio_play_sound(snd_prologue_boss_cast, 3, 0);
scr_set_lt();
