function scr_contract_get_target(arg0, arg1, arg2 = 0)
{
    var _target_list = ds_map_find_value(arg0, "Targets");
    var _target_value = undefined;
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
                _target_value = ds_list_find_value(_task_list, j + arg2);
                break;
            }
        }
        
        if (_target_value != undefined)
            break;
    }
    
    return _target_value;
}
