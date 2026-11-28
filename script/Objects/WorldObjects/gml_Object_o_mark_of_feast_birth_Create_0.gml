event_inherited();
cast_frame = 3;
alpha = 0;
lumalpha = 0;
image_speed = 1;

with (scr_guiAnimation_ext(x, y, sprite_index, 1, image_speed, 0, 16777215, 0))
    scr_light_off();

is_flying = false;
spell = 5435;
can_reflect = true;
