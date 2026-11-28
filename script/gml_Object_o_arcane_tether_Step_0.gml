event_inherited();
var _trg_speed = 10;

if (!is_execute)
{
    speed = _trg_speed;
}
else if (is_execute == 1)
{
    if (instance_exists(target))
        x = target.stX;
    
    speed = 0;
}

image_speed = speed / _trg_speed;
image_alpha = lerp(image_alpha, 1, 0.3);
image_yscale = image_alpha;
depth = -y - 104;
image_angle = direction;
