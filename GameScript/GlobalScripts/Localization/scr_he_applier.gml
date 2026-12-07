function scr_he_applier(arg0, arg1, arg2, arg3, arg4)
{
    if (!object_is_ancestor(object_index, o_unit))
    {
        if (object_is_ancestor(object_index, o_inv_consum) && instance_exists(arg0))
            return arg0.id;
        
        if (variable_instance_exists(id, "owner") && is_numeric(owner) && instance_exists(owner))
            return owner.id;
        
        return -4;
    }
    
    if (!instance_exists(arg0))
        return -4;
    
    var _key = "";
    
    if (arg2 >= 0 && object_exists(arg2))
    {
        _key = object_get_name(arg2);
    }
    else
    {
        _key = gml_Script_scr_he_zone_key(arg1, arg3, arg4);
        
        if (_key == "")
            _key = gml_Script_scr_he_temp_key(arg1, arg3, arg4, arg0);
    }
    
    gml_Script_scr_he_init();
    
    if (_key == "" || !ds_map_exists(global.he_icon, _key))
        return id;
    
    var _d = gml_Script_scr_he_dir(_key, arg3, arg4);
    
    if (_d == "o")
        return arg0.id;
    
    return -4;
}
