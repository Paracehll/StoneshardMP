function scr_he_temp_key(arg0, arg1, arg2, arg3)
{
    var _s = arg0;
    
    if (!is_numeric(_s) || _s < 0)
        return "";
    
    if (!object_exists(_s))
    {
        if (!instance_exists(_s))
            return "";
        
        _s = _s.object_index;
    }
    
    gml_Script_scr_he_init();
    var _name = object_get_name(_s);
    var _k = _name + "|" + arg1;
    var _sg = "";
    
    if (is_numeric(arg2) && arg2 > 0)
        _sg = "|+";
    else if (is_numeric(arg2) && arg2 < 0)
        _sg = "|-";
    
    var _a = undefined;
    
    if (instance_exists(arg3) && is_player(arg3))
    {
        _a = ds_map_find_value(global.he_alias_p, _k + _sg);
        
        if (is_undefined(_a))
            _a = ds_map_find_value(global.he_alias_p, _k);
    }
    
    if (is_undefined(_a))
        _a = ds_map_find_value(global.he_alias, _k + _sg);
    
    if (is_undefined(_a))
        _a = ds_map_find_value(global.he_alias, _k);
    
    if (is_undefined(_a))
        return _name;
    
    return _a;
}
