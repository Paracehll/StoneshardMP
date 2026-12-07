function scr_globaltile_seed_validate(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_globaltile_seed_validate"))
    {
        if (global.__smh_scr_globaltile_seed_validate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_seed_validate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = global.playerGridX;
    
    if (arg2 == undefined)
        arg2 = global.playerGridY;
    
    if (0 || global.playerGridX == -4)
        exit;
    
    var _locationTag = scr_locationGenerateTag(arg1, arg2);
    
    switch (arg0)
    {
        case "seed":
        case "growSeed":
        case "mobsSeed":
        case "presetSeed":
            var _seed = scr_globaltile_seed_get(arg0, arg1, arg2);
            
            if (scr_locationExists(_locationTag) && _seed == -1)
                scr_globaltile_set(arg0, scr_globaltile_get(arg0, arg1, arg2, -1, global.globaltile_lookup_temp), arg1, arg2);
            else if (_seed == -1 || _seed == -2)
                scr_globaltile_set(arg0, randomize(), arg1, arg2);
            
            break;
        
        case "containersSeed":
        case "Trade_Seed":
            var _seed = scr_globaltile_seed_get(arg0, arg1, arg2);
            
            if (_seed == -1)
                scr_globaltile_set(arg0, scr_globaltile_get(arg0, arg1, arg2, -1, global.globaltile_lookup_temp), arg1, arg2);
            
            break;
    }
}
