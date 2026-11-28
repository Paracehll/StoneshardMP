function scr_contract_set_target(arg0, arg1, arg2, arg3 = 0, arg4 = false)
{
    var _target_list = ds_map_find_value(arg0, "Targets");
    var _is_complete = false;
    var _target_list_size = ds_list_size(_target_list);
    
    for (var i = 0; i < _target_list_size; i++)
    {
        var _task_list = ds_list_find_value(_target_list, i);
        var _task_list_size = ds_list_size(_task_list);
        
        for (var j = 0; j < _task_list_size; j += 6)
        {
            var _target_in_list = ds_list_find_value(_task_list, j);
            
            if (_target_in_list == arg1)
            {
                if (!arg4)
                {
                    ds_list_set(_task_list, j + arg3, arg2);
                }
                else
                {
                    var _value = ds_list_find_value(_task_list, j + arg3);
                    ds_list_set(_task_list, j + arg3, _value + arg2);
                }
                
                _is_complete = true;
            }
        }
    }
    
    return _is_complete;
}
