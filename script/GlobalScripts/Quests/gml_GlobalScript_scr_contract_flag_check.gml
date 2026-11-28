function scr_contract_flag_check(arg0, arg1)
{
    if (__is_undefined(arg0))
        return false;
    
    var _mask = ds_map_find_value(arg0, "Special_Flags") ?? UnknownEnum.Value_0;
    return (_mask & arg1) == arg1;
}

function scr_contract_flag_set(arg0, arg1, arg2 = true)
{
    if (__is_undefined(arg0))
        return false;
    
    if (arg2)
    {
        if (!(ds_map_find_value(arg0, "Special_Flags") & arg1))
            ds_map_set(arg0, "Special_Flags", ds_map_find_value(arg0, "Special_Flags") | arg1);
    }
    else if (ds_map_find_value(arg0, "Special_Flags") & arg1)
    {
        ds_map_set(arg0, "Special_Flags", ds_map_find_value(arg0, "Special_Flags") ^ arg1);
    }
}

function scr_contract_flag_unset(arg0, arg1)
{
    if (__is_undefined(arg0))
        return false;
    
    if (ds_map_find_value(arg0, "Special_Flags") & arg1)
        ds_map_set(arg0, "Special_Flags", ds_map_find_value(arg0, "Special_Flags") ^ arg1);
}

enum UnknownEnum
{
    Value_0
}
