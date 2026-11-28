function scr_barrier_fill_cells_simple()
{
    var _offset_array = variable_instance_get_ext(id, "placelist_offset", -1);
    var _offset_x = 0;
    var _offset_y = 0;
    
    if (_offset_array != -1)
    {
        _offset_x = _offset_array[0];
        _offset_y = _offset_array[1];
    }
    
    for (var i = 0; i < argument_count; i += 2)
    {
        placelist[i] = argument[i] * image_xscale;
        placelist[i + 1] = argument[i + 1];
    }
    
    try
    {
        for (var i = 0; i < argument_count; i += 2)
        {
            var _x = ((x + _offset_x) div 26) + placelist[i];
            var _y = ((y + _offset_y) div 26) + placelist[i + 1];
            ds_grid_add(o_controller.posgrid, _x, _y, id);
        }
    }
    catch (_error)
    {
        __show_debug_message("Сould not find any instance o_controller");
    }
}
