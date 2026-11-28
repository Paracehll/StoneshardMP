function scr_skill_check_target_repeat(arg0, arg1 = true)
{
    var _can_work = true;
    var _array_length = array_length(target_execute_array);
    
    for (var i = 0; i < _array_length; i++)
    {
        if (arg0 == target_execute_array[i])
        {
            _can_work = false;
            break;
        }
    }
    
    if (_can_work && arg1)
    {
        with (object_index)
            array_push(target_execute_array, arg0);
    }
    
    return _can_work;
}
