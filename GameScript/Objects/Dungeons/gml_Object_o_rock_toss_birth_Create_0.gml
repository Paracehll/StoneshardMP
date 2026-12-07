event_inherited();
alarm[1] = 1;
image_speed = 1;

if (x > mouse_x)
    image_xscale = 1;
else
    image_xscale = -1;

scr_light_off();
blend = make_colour_rgb(231, 137, 22);
cast_frame = 2;
spell = 5528;
is_flying = false;
is_visisble_lock = true;
