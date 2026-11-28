function scr_he_skill_src(arg0)
{
    var _skillObj = ds_map_find_value(global.he_skill, gml_Script_scr_he_key(arg0, false));
    
    if (is_undefined(_skillObj) || _skillObj < 0)
        return -4;
    
    var _src = _skillObj;
    
    if (!object_is_ancestor(_skillObj, o_skill_passive))
    {
        var _ico = asset_get_index(object_get_name(_skillObj) + "_ico");
        
        if (_ico >= 0)
            _src = _ico;
    }
    
    var _from = gml_Script_scr_he_from(arg0);
    var _fromId = -4;
    
    if (is_numeric(_from) && instance_exists(_from))
        _fromId = _from.id;
    
    var _best = -4;
    var _mine = -4;
    var _any = -4;
    
    with (_src)
    {
        if (_any == -4)
            _any = id;
        
        var _enemyCopy = variable_instance_exists(id, "is_enemy_skill") && is_enemy_skill;
        
        if (_mine == -4 && !_enemyCopy)
            _mine = id;
        
        if (_best == -4 && _fromId != -4 && variable_instance_exists(id, "owner") && is_numeric(owner) && instance_exists(owner))
        {
            var _ownerId = owner.id;
            
            if (_ownerId == _fromId)
                _best = id;
        }
    }
    
    if (_best != -4)
        return _best;
    
    if (_mine != -4)
        return _mine;
    
    return _any;
}
