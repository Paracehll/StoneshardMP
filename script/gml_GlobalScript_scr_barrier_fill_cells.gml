function scr_barrier_fill_cells()
{
    var _offset_array = variable_instance_get_ext(id, "placelist_offset", -1);
    var _offset_x = 0;
    var _offset_y = 0;
    
    if (_offset_array != -1)
    {
        _offset_x = _offset_array[0];
        _offset_y = _offset_array[1];
    }
    
    try
    {
        for (var i = 0; i < argument_count; i += 2)
        {
            placelist[i] = argument[i] * image_xscale;
            placelist[i + 1] = argument[i + 1];
        }
        
        for (var i = 0; i < argument_count; i += 2)
        {
            if (scr_is_can_broke())
                scr_collision_add_stuff(o_controller.newgrid, ((x + _offset_x) div 26) + placelist[i], ((y + _offset_y) div 26) + placelist[i + 1]);
            else
                scr_collision_add(o_controller.newgrid, ((x + _offset_x) div 26) + placelist[i], ((y + _offset_y) div 26) + placelist[i + 1]);
        }
        
        if (object_is_ancestor(object_index, o_broken_stuff) || object_is_ancestor(object_index, c_container) || object_is_ancestor(object_index, c_broken) || object_is_ancestor(object_index, c_barrels))
        {
            for (var i = 0; i < argument_count; i += 2)
                ds_grid_add(o_controller.posgrid, ((x + _offset_x) div 26) + placelist[i], ((y + _offset_y) div 26) + placelist[i + 1], id);
        }
        else if (!object_is_ancestor(object_index, o_door_parent))
        {
            var i = 0;
            
            while (i < argument_count)
                i += 2;
        }
        
        hasCollision = true;
    }
    catch (_error)
    {
        __show_debug_message("Сould not find any instance o_controller");
    }
}
