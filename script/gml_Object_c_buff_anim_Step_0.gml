if (instance_exists(target))
{
    depth = target.depth - 1;
    
    if (object_is_ancestor(target.object_index, o_unit))
    {
        var _shift_array = ds_map_find_value(anchorTargetShifts, target.object_index);
        var _shift_x = 0;
        var _shift_y = 0;
        
        if (!__is_undefined(_shift_array))
        {
            _shift_x = _shift_array[0];
            _shift_y = _shift_array[1];
        }
        
        image_xscale = target.image_xscale;
        x = target.draw_x + (_shift_x * image_xscale);
        y = target.draw_y + _shift_y;
    }
    else
    {
        x = target.x;
        y = target.y;
    }
    
    targetVisible = target.visible;
    visible = targetVisible;
}

light.x = x;
light.y = y;
