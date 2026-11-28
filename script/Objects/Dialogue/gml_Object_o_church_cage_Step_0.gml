if (speed == 0)
    image_angle = sin(seed + (current_time / 500));

depth = -y;
var _yy = 388;

if (y > _yy)
{
    image_speed = 1;
    speed = 0;
    gravity = 0;
    y = _yy;
    scr_animationCreate(x, y, choose(13632, 4137), depth - 1);
    instance_create_depth(x, y, 0, brokencage);
}
