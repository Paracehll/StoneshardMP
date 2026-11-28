function scr_bresenhams_line_get_collision(arg0, arg1)
{
    var _list = scr_bresenhams_line_get_list(arg0.x, arg0.y, arg1.x, arg1.y);
    var _result = false;
    var _x = 0;
    var _y = 0;
    var _size = ds_list_size(_list);
    var _size_end = _size - 2;
    
    for (var i = 0; i < _size; i += 2)
    {
        _x = ds_list_find_value(_list, i);
        _y = ds_list_find_value(_list, i + 1);
        
        if (__is_undefined(_x) || __is_undefined(_y))
        {
            continue;
        }
        else
        {
            if (i < _size_end)
            {
                var _next_x = ds_list_find_value(_list, i + 2);
                var _next_y = ds_list_find_value(_list, i + 3);
                print_i(_x, _y, _next_x, _next_y);
                
                if (!scr_grid_next_validate(_x, _y, _next_x, _next_y))
                {
                    print_i(123);
                    _result = true;
                    break;
                }
            }
            
            _x = scr_round_cell(_x * 26) + 13;
            _y = scr_round_cell(_y * 26) + 13;
            var _is_unit = false;
            var _id = -4;
            
            with (scr_tile_get_instance(_x, _y, 0, 0))
            {
                _id = id;
                _is_unit = object_is(object_index, 3804);
            }
            
            if (scr_pat_prototype(_x, _y, 0, 0) && !_is_unit)
            {
                print_i("_id", _id);
                _result = true;
                break;
            }
        }
    }
    
    _list = __dsDebuggerListDestroy(_list);
    return _result;
}
