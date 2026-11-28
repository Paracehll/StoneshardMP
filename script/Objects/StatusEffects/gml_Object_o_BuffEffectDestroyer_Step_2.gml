if (owner != -4)
{
    if (instance_exists(owner))
    {
        x = owner.x;
        y = owner.y;
    }
    else
    {
        instance_destroy();
        exit;
    }
}

image_xscale *= 2;
image_yscale = 1 / image_xscale;
image_alpha = image_yscale;

if (image_yscale <= 0.03)
    instance_destroy();
