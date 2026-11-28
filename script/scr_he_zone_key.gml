function scr_he_zone_key(arg0, arg1, arg2)
{
    if (!variable_global_exists("he_zone") || !instance_exists(global.he_zone))
        return "";
    
    var _s = arg0;
    
    if (!is_numeric(_s) || _s < 0)
        return "";
    
    if (!object_exists(_s) && instance_exists(_s))
        _s = _s.object_index;
    
    if (!object_exists(_s))
        return "";
    
    if (_s != 5677 && !object_is_ancestor(_s, o_unit))
        return "";
    
    var _z = global.he_zone;
    var _sp = _z.spell;
    
    if (!is_numeric(_sp) || !object_exists(_sp))
        return "";
    
    var _name = object_get_name(_sp);
    gml_Script_scr_he_init();
    var _signs = ds_map_find_value(global.he_made, _name + "|" + arg1);
    
    if (is_undefined(_signs))
        return "";
    
    if (string_pos("?", _signs) == 0)
    {
        var _sg = "+";
        
        if (is_numeric(arg2) && arg2 < 0)
            _sg = "-";
        
        if (string_pos(_sg, _signs) == 0)
            return "";
    }
    
    return _name;
}
