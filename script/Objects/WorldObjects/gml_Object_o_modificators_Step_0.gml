if (instance_exists(target))
{
    if (instance_exists(o_player))
    {
        if (!is_player(target))
            image_xscale = false;
        else
            image_xscale = true;
    }
}

diss /= 1.7;
image_xscale = 1 + diss;
image_yscale = image_xscale;
image_alpha = 1 - diss;
shine /= 1.25;

if (have_stages)
    textTransform = lerp(textTransform, 1, 0.2);
