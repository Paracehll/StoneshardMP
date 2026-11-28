time++;

if (time >= time_max)
{
    instance_destroy();
    exit;
}

var _progress = time / time_max;
image_alpha = _progress;
image_angle = random(90) * max(0, 1 - _progress);
image_xscale = (size / sprite_get_width(sprite_index)) * _progress;
image_yscale = image_xscale;
