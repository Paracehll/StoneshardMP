function scr_animationCreate(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    if (variable_global_exists("__smh_scr_animationCreate"))
    {
        if (global.__smh_scr_animationCreate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_animationCreate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg3 == undefined)
        arg3 = -y + 18;
    
    if (arg4 == undefined)
        arg4 = false;
    
    if (arg5 == undefined)
        arg5 = false;
    
    if (arg6 == undefined)
        arg6 = false;
    
    with (instance_create_depth(arg0, arg1, arg3, o_simple_animation_object))
    {
        sprite_index = arg2;
        
        if (arg4 && !scr_isInFog(x, y))
            blocker = scr_animation_blocker_create();
        
        if (arg5)
            scr_set_lt();
        
        is_loop = arg6;
        return id;
    }
}

function dissaperingCreate(arg0, arg1, arg2, arg3 = 0, arg4 = 1, arg5 = depth + 1, arg6 = image_xscale)
{
    with (instance_create_depth(arg0, arg1, arg5, o_dissapering))
    {
        sprite_index = arg2;
        targetAlpha = arg4;
        image_alpha = arg3;
        image_xscale = arg6;
        return id;
    }
}
