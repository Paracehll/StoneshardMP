function scr_unit_skill_bestial_charge_line_collision(arg0, arg1, arg2 = 5)
{
    var _line_array = scr_unit_skill_bestial_charge_line_get(arg0, arg1, arg2);
    var _count = array_length(_line_array);
    var _count_end = _count - 2;
    
    for (var i = 0; i < _count; i += 2)
    {
        var _x = _line_array[i];
        var _y = _line_array[i + 1];
        
        if (i == 0)
        {
            var _is_unit = false;
            
            with (scr_tile_get_instance(_x, _y, 0, 0))
                _is_unit = object_is(object_index, 3804);
            
            if (scr_pat_prototype(_x, _y, 0, 0) && !_is_unit)
                return true;
        }
    }
    
    return false;
}
