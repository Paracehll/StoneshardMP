function scr_create_aoe(arg0, arg1, arg2, arg3, arg4)
{
    var _pattern = "normal";
    var _main_owner = arg0;
    var _invisible_mid = false;
    
    if (variable_instance_exists(id, "skill"))
    {
        if (skill == "Schism")
            _invisible_mid = true;
        
        _pattern = scr_get_value_Dmap(skill, "Pattern");
    }
    
    if (arg1 >= 10 || arg3)
    {
        if (arg1 >= 10)
            arg1 -= 10;
        
        var _owner = id;
        
        if (arg3)
            arg1 = arg1 div 2;
        
        var i = -arg1;
        
        while (i <= arg1)
        {
            var j = -arg1;
            
            for (; j <= arg1; j += 1)
            {
                var _is_middle = false;
                
                if (i == 0 && j == 0)
                {
                    _is_middle = true;
                    
                    if (_pattern == "circle")
                        continue;
                }
                
                with (instance_create_depth(arg0.x + (26 * i), arg0.y + (26 * j), 0, o_skill_aoe_zone))
                {
                    owner = _owner;
                    is_square = true;
                    main_owner = _main_owner;
                    shift_x = 26 * i;
                    shift_y = 26 * j;
                    is_moving = arg3;
                    target_group = arg4;
                    owner_is_player = is_player(main_owner);
                    is_middle = _is_middle;
                    
                    if (_is_middle && _invisible_mid)
                        invisible = true;
                    
                    event_perform(ev_step, ev_step_normal);
                }
            }
            
            i += 1;
        }
    }
    else if (_pattern == "normal" || _pattern == "line")
    {
        var _is_line = false;
        
        if (_pattern == "line")
            _is_line = true;
        
        repeat (arg1)
        {
            repeat (arg2 / 2)
            {
                with (scr_create_one_aoe(arg0, -45, _main_owner, arg3))
                    is_line_pattern = _is_line;
                
                with (scr_create_one_aoe(arg0, 45, _main_owner, arg3))
                    is_line_pattern = _is_line;
            }
            
            with (scr_create_one_aoe(arg0, 0, _main_owner, arg3))
            {
                arg0 = id;
                is_line_pattern = _is_line;
            }
        }
    }
    else if (_pattern == "five")
    {
        var _left = scr_create_one_aoe(arg0, -45, _main_owner, arg3);
        var _right = scr_create_one_aoe(arg0, 45, _main_owner, arg3);
        scr_create_one_aoe(arg0, 0, _main_owner, arg3);
        scr_create_one_aoe(_left, -160, _main_owner, arg3);
        scr_create_one_aoe(_right, 160, _main_owner, arg3);
    }
    else if (_pattern == "pyramid" || _pattern == "pyramid_shift")
    {
        var _local_width = arg1 - 1;
        var _is_start_shift = _pattern == "pyramid_shift";
        
        repeat (arg1)
        {
            var _start = scr_create_one_aoe(arg0, 0, _main_owner, arg3, _is_start_shift);
            arg0 = _start;
            
            repeat (_local_width)
            {
                with (scr_create_one_aoe(arg0, 45, _main_owner, arg3, _is_start_shift))
                    arg0 = id;
            }
            
            arg0 = _start;
            
            repeat (_local_width)
            {
                with (scr_create_one_aoe(arg0, -45, _main_owner, arg3, _is_start_shift))
                    arg0 = id;
            }
            
            arg0 = _start;
            _local_width--;
        }
    }
    else if (_pattern == "line")
    {
        repeat (arg1)
        {
            with (scr_create_one_aoe(arg0, 0, _main_owner, arg3))
            {
                arg0 = id;
                is_line_pattern = true;
            }
        }
    }
    
    return arg0;
}
