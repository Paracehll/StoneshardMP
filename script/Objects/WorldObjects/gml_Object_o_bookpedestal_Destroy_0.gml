event_inherited();

with (bookID)
{
    depthshift = 0;
    update_depth = true;
    targ_x = x + 13 + random_range(-2, 2);
    targ_y = y + 13 + random_range(-2, 2);
    speed = 8;
    gravity = 0.6;
    direction = 90;
}
