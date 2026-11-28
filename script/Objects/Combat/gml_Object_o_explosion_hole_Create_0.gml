event_inherited();
culling = 2;
depth = -y + 100;

if (!scr_is_ground(x, y))
    instance_destroy();
