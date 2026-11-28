function scr_he_key_name(arg0)
{
    var _b = arg0;
    
    if (_b.object_index != o_temp_incr_atr)
        return object_get_name(_b.object_index);
    
    if (variable_instance_exists(_b, "he_key"))
        return _b.he_key;
    
    return gml_Script_scr_he_temp_key(_b.source, _b.atr, _b.param, _b.target);
}
