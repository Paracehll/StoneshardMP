function scr_modifier_change(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_modifier_change"))
    {
        if (global.__smh_scr_modifier_change)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_modifier_change", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _modifierID = -4;
    
    if (arg2 > 0)
    {
        with (arg0)
        {
            _modifierID = scr_instance_exists_in_list(arg1);
            
            if (_modifierID)
            {
                with (_modifierID)
                {
                    if (duration < arg3)
                        duration = min(arg3, duration + arg2);
                    else
                        duration = arg3;
                    
                    if (instance_exists(target) && !target.buffs_is_change)
                        duration++;
                }
            }
            else
            {
                _modifierID = scr_effect_create(arg1, min(arg3, arg2), arg0, arg0);
            }
        }
    }
    
    return _modifierID;
}
