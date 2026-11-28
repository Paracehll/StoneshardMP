event_inherited();

with (light)
    lumalpha = 0;

image_speed = 1;
alarm[0] = 1;

with (instance_create_depth(x, y, 0, o_petrificationcracks))
    owner = other.id;
