function scr_npc_work()
{
    if (variable_global_exists("__smh_scr_npc_work"))
    {
        if (global.__smh_scr_npc_work)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_npc_work", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (array_length(target_array) > 0)
    {
        var _target = target_array[time_period];
        
        if (!instance_exists(target))
        {
            target = _target;
        }
        else if (target != _target && scr_tile_distance(target, _target) == 0)
        {
            target = _target;
            state = "idle";
            event_user(7);
            scr_update_FSM_NPC();
            state = "work";
        }
    }
    
    switch (time_period)
    {
        case 0:
            if (time_period_morning != -4)
                time_period_morning();
            
            break;
        
        case 1:
            if (time_period_day != -4)
                time_period_day();
            
            break;
        
        case 2:
            if (time_period_evening != -4)
                time_period_evening();
            
            break;
        
        case 3:
            if (time_period_night != -4)
                time_period_night();
            
            break;
    }
}
