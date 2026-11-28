function scr_choose_body_part()
{
    if (!object_is_ancestor(object_index, o_unit))
        return "";
    
    if (argument_count == 0)
    {
        var _size = array_length(Body_Part_available);
        
        if (_size == 0)
        {
            return "";
        }
        else
        {
            var _bodypart_count = array_length(Body_Part_available);
            var _tors_chance = min(100, (100 / _bodypart_count) + 20);
            
            if (_tors_chance == 100)
                return "tors";
            
            var _head_chance = min(100 - _tors_chance, 100 / _bodypart_count);
            var _result = 0;
            
            if (scr_chance_value(_tors_chance))
                _result = 1;
            
            if (scr_chance_value(_head_chance))
                _result = 2;
            
            if (_result == 1)
                return "tors";
            else if (_result == 2)
                return "head";
            else
                return scr_choose_body_part("rlegs", "legs", "rhand", "lhand");
        }
    }
    else
    {
        var _part = "";
        var _is_find = false;
        var _length = array_length(Body_Part_available);
        
        for (var i = 0; i < _length; i++)
        {
            for (var j = 0; j < argument_count; j++)
            {
                if (argument[j] == Body_Part_available[i])
                {
                    _part = argument[j];
                    
                    if (scr_chance_value(110 / argument_count))
                    {
                        _is_find = true;
                        break;
                    }
                }
            }
            
            if (_is_find)
                break;
        }
        
        if (_part == "")
            _part = Body_Part_available[0];
        
        return _part;
    }
}

function scr_choose_body_part_min(arg0 = -1)
{
    var _compare_function = function(arg0, arg1)
    {
        return sign(ds_map_find_value_ext(Body_Parts_map, arg0, 0) - ds_map_find_value_ext(Body_Parts_map, arg1, 0));
    };
    
    array_sort(Body_Part_available, _compare_function);
    
    if (arg0 == -1)
        return Body_Part_available[0];
    
    var _available_length = array_length(Body_Part_available);
    var _length = array_length(arg0);
    
    for (var i = 0; i < _available_length; i++)
    {
        for (var j = 0; j < _length; j++)
        {
            if (arg0[j] == Body_Part_available[i])
                return arg0[j];
        }
    }
    
    return Body_Part_available[0];
}
