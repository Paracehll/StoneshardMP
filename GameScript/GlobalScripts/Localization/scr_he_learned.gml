function scr_he_learned(arg0, arg1)
{
    var _obj = arg0;
    
    if (!object_exists(_obj) || !instance_exists(arg1))
        return false;
    
    if (!object_is_ancestor(_obj, o_skill_passive))
    {
        var _ico = asset_get_index(object_get_name(_obj) + "_ico");
        
        if (_ico >= 0)
            _obj = _ico;
    }
    
    var _u = arg1.id;
    var _has = false;
    
    with (_obj)
    {
        if (!_has && variable_instance_exists(id, "is_open") && is_open && variable_instance_exists(id, "owner") && is_numeric(owner) && instance_exists(owner))
        {
            var _ow = owner.id;
            
            if (_ow == _u)
                _has = true;
        }
    }
    
    return _has;
}
