if (!instance_exists(parent))
{
    return instance_destroy();
}
else
{
    visible = parent.visible;
    var negscale = (1 - image_yscale) * 5;
    x = parent.draw_x;
    y = (parent.draw_y + 4) - (sprite_get_yoffset(parent.spr) * isVerticalAlign);
    image_angle = 20 * (1 - image_yscale);
    image_yscale = lerp(image_yscale, 1, 0.3);
    
    if (done)
    {
        image_alpha = lerp(image_alpha, 0, 0.3);
        
        if (image_alpha < 0.05)
            instance_destroy();
    }
    else
    {
        image_alpha = 0.75;
    }
}
