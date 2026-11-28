var _multiplicator = 0.2;

if (alarm[0] <= 0)
{
    image_xscale = lerp(image_xscale, 0, _multiplicator);
    image_yscale = image_xscale;
    speed = lerp(speed, 2, _multiplicator);
}

if (image_xscale <= 0.03)
    instance_destroy();
