function scr_cast_knockback(arg0, arg1, arg2 = 1, arg3 = false, arg4 = -4)
{
    var _is_knockback = false;
    
    if (instance_exists(arg0) && instance_exists(arg1))
    {
        if (arg1.HP > 0 && (object_is_ancestor(arg1.object_index, o_unit) && !arg1.Knockback_Immunity))
        {
            var dir = point_direction(arg0.x, arg0.y, arg1.x, arg1.y);
            
            with (instance_create_depth(arg0.x, arg0.y, 0, o_knockback))
            {
                target = arg1;
                owner = arg0;
                passive = true;
                is_reverse = arg3;
                distance = arg2;
                image_angle = dir;
                _is_knockback = scr_knockback(arg4);
                
                if (_is_knockback)
                {
                    var _show_hint = false;
                    
                    if (is_player(owner))
                    {
                        scr_characterStatsUpdateAdd("knockback", 1);
                        _show_hint = true;
                    }
                    else if (is_player(target))
                    {
                        scr_characterStatsUpdateAdd("knockbackReceived", 1);
                        _show_hint = true;
                    }
                    
                    if (_show_hint && !scr_dialogue_complete("knockback"))
                    {
                        scr_dialogue_complete("knockback", true);
                        scr_hintCreate(50, global.cameraHeight / 2, "knockback", 1, -4, 0, 0, 1);
                    }
                }
            }
        }
    }
    
    return _is_knockback;
}
