if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

with (owner)
{
    other.visible = other.isVisibleForce ? true : visible;
    var _offsetX = 0;
    var _offsetY = 0;
    
    if (object_is_ancestor(object_index, o_unit))
    {
        other.x = draw_x - x;
        other.y = draw_y - y;
    }
    else
    {
        other.x = 0;
        other.y = 0;
    }
    
    switch (other.sideX)
    {
        case 0:
            other.x += (bbox_left - 5 - _offsetX);
            break;
        
        case 2:
            other.x += (bbox_right + 5 + _offsetX);
            break;
        
        case 1:
            other.x += (bbox_left + ((bbox_right - bbox_left) / 2));
            break;
    }
    
    switch (other.sideY)
    {
        case 0:
            other.y += (bbox_top - 5 - _offsetY);
            break;
        
        case 2:
            other.y += (bbox_bottom + 5 + _offsetY);
            break;
        
        case 1:
            other.y += (bbox_top + ((bbox_bottom - bbox_top) / 2));
            break;
    }
}

if (playEffect)
{
    var _scale = (1 - image_yscale) * 5;
    image_angle = (1 - image_yscale) * 20;
    image_xscale = 1;
    image_yscale = lerp(image_yscale, 1, 0.3) * (1 + (0.03 * sin(current_time / 500)));
    x += random_range(-_scale, _scale);
    y += random_range(-_scale, _scale);
}

if (done)
{
    image_alpha = lerp_ext(image_alpha, 0, 0.3, 0.05);
    
    if (image_alpha == 0)
    {
        instance_destroy();
        exit;
    }
}
