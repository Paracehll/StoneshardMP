event_inherited();
culling = 2;
depth = -1;
owner = -4;
xx = choose(0, 26);
yy = choose(0, 26);
image_speed = 0.2;
KD = 3;

if (!scr_is_ground(x, y))
    instance_destroy();
