function scr_actionsLogItem(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_actionsLogItem"))
    {
        if (global.__smh_scr_actionsLogItem)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_actionsLogItem", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _space = scr_actionsLogGetSpace();
    var _dot = scr_actionsLogGetSymbol("dot");
    global.actionsLogBuffer = _space + arg2 + arg3 + "~/~" + _dot;
    scr_actionsLog(arg0, arg1);
}
