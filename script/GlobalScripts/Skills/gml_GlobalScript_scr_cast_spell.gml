function scr_cast_spell(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    if (variable_global_exists("__smh_scr_cast_spell"))
    {
        if (global.__smh_scr_cast_spell)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_cast_spell", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg4 == undefined)
        arg4 = x;
    
    if (arg5 == undefined)
        arg5 = y;
    
    if (arg6 == undefined)
        arg6 = false;
    
    if (arg7 == undefined)
        arg7 = object_get_name(object_index);
    
    if (arg8 == undefined)
        arg8 = -4;
    
    if (is_string(arg0))
        arg0 = __asset_get_index(arg0);
    
    var _id = -4;
    
    with (instance_create_depth(arg4, arg5, 0, arg0))
    {
        target = arg1;
        owner = arg2;
        point = target;
        
        if (instance_exists(target))
        {
            target_x = target.x;
            target_y = target.y;
        }
        
        is_crit = arg6;
        name = arg7;
        damage = arg3;
        scr_set_startcast(arg8);
        _id = id;
    }
    
    if (is_player(arg1))
        arg1 = 5376;
    
    with (o_db_gaping_wound)
    {
        if (target == arg1)
            event_user(4);
    }
    
    return _id;
}
