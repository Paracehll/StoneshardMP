function scr_consum_get_number(arg0)
{
    num = 0;
    
    if (__is_undefined(arg0))
    {
        if (object_is_ancestor(object_index, o_inv_consum))
            idName = string_delete(object_get_name(object_index), 1, 6);
        else if (object_is_ancestor(object_index, o_abstractGrow))
            idName = tmc_string_between_s(object_get_name(object_index), "o_", "Grow", false);
        else
            idName = string_delete(object_get_name(object_index), 1, 7);
    }
    else
    {
        idName = arg0;
    }
    
    var array = global.consum_csv;
    var _size = array_height_2d(array);
    
    for (var i = 0; i < _size; i++)
    {
        if (array[i][0] == idName)
        {
            num = i;
            break;
        }
    }
}

function scr_consum_get_id_name()
{
    var _object_name = object_get_name(object_index);
    
    if (object_is_ancestor(object_index, o_inv_consum))
        idName = string_delete(_object_name, 1, 6);
    else if (object_is_ancestor(object_index, o_abstractGrow))
        idName = tmc_string_between_s(_object_name, "o_", "Grow", false);
    else if (string_count("_used", _object_name))
        idName = string_copy(_object_name, 3, string_length(_object_name) - 7) + "s";
    else
        idName = string_delete(_object_name, 1, 7);
}
