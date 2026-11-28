event_inherited();
scr_collision_clear(o_controller.newgrid, x / 26, y / 26);

with (scr_animationCreate(x, y, 16779, depth, true))
    scr_set_lt();

audio_stop_sound(snd);
