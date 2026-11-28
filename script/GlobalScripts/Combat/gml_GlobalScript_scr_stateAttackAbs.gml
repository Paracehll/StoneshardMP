function scr_stateAttackAbs(arg0)
{
    if (variable_global_exists("__smh_scr_stateAttackAbs"))
    {
        if (global.__smh_scr_stateAttackAbs)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_stateAttackAbs", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg0 == undefined)
        arg0 = false;
    
    is_absolute_state_transition = true;
    absolute_state_transition = scr_stateAttack;
    
    if (arg0)
        script_execute(scr_enemy_choose_state_new);
}
