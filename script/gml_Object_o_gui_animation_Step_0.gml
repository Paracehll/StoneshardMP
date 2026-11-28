image_alpha = 1 - (image_index / image_number);
alpha = n_alpha * image_alpha;
lumalpha = alpha;
light_scale_y = light_scale_x;

if (instance_exists(owner))
{
    if (scale_update)
        image_xscale = owner.image_xscale;
    
    if (position_update)
    {
        if (object_is(owner.object_index, 3804))
        {
            x = owner.draw_x + (x_shift * image_xscale);
            y = owner.draw_y + y_shift;
        }
        else
        {
            x = owner.x + (x_shift * image_xscale);
            y = owner.y + y_shift;
        }
    }
    
    if (depth_update)
        depth = owner.depth + depth_offset;
    
    visible = owner.visible;
    
    if (!visible)
    {
        image_speed = 100;
        isBlockActions = false;
    }
}
