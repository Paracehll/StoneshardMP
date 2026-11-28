event_inherited();
scr_light_off();
scr_damage_init();
image_speed = 1;
scr_set_lt();
alarm[0] = 12;
angle = 0;
len = 0;
depth = -y + 2;
image_yscale = 1;
luft = 4;
is_created = false;
xx = 0;
yy = 0;

if (instance_number(object_index) < 2)
    scr_audio_play_at(2172);
