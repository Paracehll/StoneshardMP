function scr_temp_incr_atr(arg0, arg1, arg2 = 1, arg3 = 5376, arg4 = 5376, arg5 = false, arg6 = false, arg7 = object_index, arg8 = 1, arg9 = false)
{
    if (!instance_exists(arg3))
        return -4;
    
    if (!object_is_ancestor(arg3.object_index, o_player) && !object_is_ancestor(arg3.object_index, o_enemy))
        return -4;
    
    if (instance_exists(arg7) && arg3.object_index == arg7.object_index)
        arg7 = other.object_index;
    
    with (scr_effect_create(6171, arg2, arg3, arg4, arg8, true, false, arg9))
    {
        atr = arg0;
        param = arg1;
        calculation = arg6;
        source = arg7;
        
        if (!arg9)
        {
            var _he_zk = gml_Script_scr_he_zone_key(arg7, arg0, arg1);
            
            if (_he_zk != "")
                he_key = _he_zk;
        }
        
        if (instance_exists(arg7) && object_is_ancestor(arg7, o_skill_category))
            can_save = false;
        
        if (arg2 == -4)
            have_duration = false;
        
        event_perform(ev_alarm, 2);
        return id;
    }
    
    return -4;
}
