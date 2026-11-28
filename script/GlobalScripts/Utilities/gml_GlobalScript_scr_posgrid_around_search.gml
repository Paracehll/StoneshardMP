function scr_posgrid_around_search(arg0, arg1, arg2 = -4, arg3 = false)
{
    var _is_object_check = arg2 != -4;
    var _result = -4;
    var _result_id = -4;
    var _is_continue = true;
    
    if (arg3)
        _result = [];
    
    var _instance_is_script = instance_is;
    
    if (is_array(arg2))
        _instance_is_script = instance_is_array;
    
    with (o_controller)
    {
        for (var i = -1; i <= 1; i++)
        {
            for (var j = -1; j <= 1; j++)
            {
                if (i == 0 && j == 0)
                    continue;
                
                var _posgrid_instance = ds_grid_get_ext(posgrid, arg0 + i, arg1 + j);
                
                with (_posgrid_instance)
                {
                    if (_is_object_check)
                    {
                        if (_instance_is_script(id, arg2))
                        {
                            _result_id = id;
                            _is_continue = false;
                            break;
                        }
                    }
                    else
                    {
                        _result_id = id;
                        _is_continue = false;
                    }
                    
                    if (_result_id == id)
                    {
                        if (arg3)
                            array_push(_result, _result_id);
                        else
                            _result = _result_id;
                    }
                }
                
                if (!_is_continue && !arg3)
                    break;
            }
        }
    }
    
    return _result;
}
