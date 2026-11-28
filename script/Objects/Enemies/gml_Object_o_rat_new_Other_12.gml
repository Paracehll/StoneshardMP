var _dir = point_direction(startX, startY, endX, endY);

if ((_dir >= 0 && _dir <= 45) || (_dir >= 315 && _dir <= 360))
{
    sprite_index = (state == 12) ? s_rat_walk_side : s_rat_run_side;
    image_xscale = 1;
}
else if ((_dir >= 270 && _dir <= 315) || (_dir >= 225 && _dir <= 270))
{
    sprite_index = (state == 12) ? s_rat_walk_front : s_rat_run_front;
    image_xscale = 1;
}
else if ((_dir >= 180 && _dir <= 225) || (_dir >= 135 && _dir <= 180))
{
    sprite_index = (state == 12) ? s_rat_walk_side : s_rat_run_side;
    image_xscale = -1;
}
else if ((_dir >= 90 && _dir <= 135) || (_dir >= 45 && _dir <= 90))
{
    sprite_index = (state == 12) ? s_rat_walk_back : s_rat_run_back;
    image_xscale = 1;
}
