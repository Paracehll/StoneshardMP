event_inherited();
scr_light_off();
image_speed = 1;
sprite_index = choose(s_schism_groundeffect, s_schism_groundeffect02, s_schism_groundeffect03);
image_index = random(image_number);
alpha = 0;
angle = 0;
is_middle = false;
depth = -y + 5;
target_angle = random_range(-12, 12);
target_yscale = random_range(0.8, 1.2);
is_created = false;
isRender = scr_chance_value(40);
alarm[0] = 1 + irandom(3);
alarm[2] = 1;
visible = false;

if (place_meeting(x, y, o_unit))
    isRender = true;
