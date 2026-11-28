function scr_bs_label(arg0, arg1)
{
    var fallback = string(arg0);
    var attrKey = arg1;
    
    if (!is_string(attrKey) || attrKey == "" || attrKey == "-")
        return fallback;
    
    if (!variable_global_exists("attribute") || !scr_bs_is_map(global.attribute))
        return fallback;
    
    var txt = ds_map_find_value(global.attribute, attrKey);
    
    if (is_string(txt) && txt != "")
        return txt;
    
    return fallback;
}
