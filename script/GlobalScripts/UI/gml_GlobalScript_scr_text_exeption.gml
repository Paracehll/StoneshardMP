function scr_text_exeption(arg0, arg1)
{
    var value = ds_map_find_value(arg0, arg1);
    
    if (__is_undefined(value))
        return arg1 + " not found";
    else
        return value;
}
