function scr_check_condition(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    var _target = 5376;
    var _attribute;
    
    if (is_string(arg0))
    {
        _attribute = scr_atr(arg0);
    }
    else
    {
        _attribute = arg0;
        _target = id;
    }
    
    with (_target)
    {
        var _current_buff = scr_instance_exists_in_list(arg4);
        var _stage = 0;
        
        if (_attribute >= arg7)
            _stage = arg3;
        else if (_attribute >= arg6)
            _stage = arg2;
        else if (_attribute >= arg5)
            _stage = arg1;
        
        if (_stage == 0)
        {
            with (_current_buff)
                instance_destroy();
        }
        else if (!scr_instance_exists_in_list(_stage))
        {
            if (_target == 5376)
            {
                with (arg4)
                {
                    if (is_player(target))
                        instance_destroy();
                }
            }
            else
            {
                with (arg4)
                {
                    if (target == _target)
                        instance_destroy();
                }
            }
            
            scr_effect_create(_stage, 0, id, id);
        }
    }
}
