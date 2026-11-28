event_inherited();

with (animation)
    is_loop = false;

scr_animationCreate(x, y, 13817, depth, false, true, false);
audio_stop_sound(snd);

with (o_b_place_of_power)
    instance_destroy();
