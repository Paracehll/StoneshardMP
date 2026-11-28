function scr_guiAnimation(arg0, arg1, arg2, arg3, arg4)
{
    if (variable_global_exists("__smh_scr_guiAnimation"))
    {
        if (global.__smh_scr_guiAnimation)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_guiAnimation", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = 1;
    
    if (arg2 == undefined)
        arg2 = 1;
    
    if (arg3 == undefined)
        arg3 = true;
    
    if (arg4 == undefined)
        arg4 = true;
    
    with (instance_create_depth(x, y, 0, o_gui_animation))
    {
        sprite_index = arg0;
        charges = arg1;
        image_speed = arg2;
        draw_with_alpha = arg3;
        isBlockActions = arg4;
        block_disable_frame = (image_number - 1) / 2;
        owner = other.id;
        image_xscale = owner.image_xscale;
        visible = owner.visible;
        
        if (!visible)
            isBlockActions = false;
        
        return id;
    }
}
