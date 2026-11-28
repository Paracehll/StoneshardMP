function scr_unitTurnGetTime()
{
    if (variable_global_exists("__smh_scr_unitTurnGetTime"))
    {
        if (global.__smh_scr_unitTurnGetTime)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_unitTurnGetTime", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    with (o_player)
        return max(alarm[4], alarm[1]);
    
    return 0;
}
