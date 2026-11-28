function scr_npc_get_global_info(arg0, arg1 = -4, arg2 = 0)
{
    if (arg1 == -4)
        arg1 = scr_npc_get_global_data();
    
    if (arg1 != -4 && id_name != "")
    {
        var _value = ds_map_find_value(arg1, arg0);
        
        if (__is_undefined(_value))
            return arg2;
        else
            return _value;
    }
    
    return arg2;
}
