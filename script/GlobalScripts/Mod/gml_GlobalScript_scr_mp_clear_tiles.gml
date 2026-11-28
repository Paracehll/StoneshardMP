function scr_mp_clear_tiles(arg0 = id)
{
    with (arg0)
    {
        if (!hasCollision)
            return 0;
        
        var _offset_array = variable_instance_get_ext(id, "placelist_offset", -1);
        var _offset_x = 0;
        var _offset_y = 0;
        
        if (_offset_array != -1)
        {
            _offset_x = _offset_array[0];
            _offset_y = _offset_array[1];
        }
        
        var _placelistLength = array_length(placelist);
        
        for (var _i = 0; _i < _placelistLength; _i += 2)
        {
            var _x = ((x + _offset_x) div 26) + placelist[_i];
            var _y = ((y + _offset_y) div 26) + placelist[_i + 1];
            scr_collision_clear(o_controller.newgrid, _x, _y);
        }
    }
}
