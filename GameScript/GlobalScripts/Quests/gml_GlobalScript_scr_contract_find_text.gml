function scr_contract_find_text(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_contract_find_text"))
    {
        if (global.__smh_scr_contract_find_text)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_contract_find_text", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var list = global.contracts_text;
    var index = ds_list_find_index(list, arg0);
    return ds_list_find_value(list, index + arg1);
}
