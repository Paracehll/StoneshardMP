function scr_he_foreign(arg0)
{
    if (variable_instance_exists(arg0, "he_foreign"))
        return arg0.he_foreign;
    
    var _o = arg0.owner;
    
    if (!is_numeric(_o) || !instance_exists(_o))
        return false;
    
    var _t = -4;
    
    if (variable_instance_exists(arg0, "target"))
        _t = arg0.target;
    
    if (!is_numeric(_t) || !instance_exists(_t))
        return !is_player(_o);
    
    var _oid = _o.id;
    var _tid = _t.id;
    
    if (_oid != _tid)
        return !is_player(_o);
    
    var _k = gml_Script_scr_he_key_name(arg0);
    gml_Script_scr_he_init();
    
    if (ds_map_exists(global.he_dish, _k))
    {
        arg0.he_foreign = false;
        arg0.he_from = _tid;
        return false;
    }
    
    var _atr = "";
    var _val = 0;
    
    if (arg0.object_index == o_temp_incr_atr)
    {
        _atr = arg0.atr;
        _val = arg0.param;
    }
    
    var _d = gml_Script_scr_he_dir(_k, _atr, _val);
    var _isPlayer = is_player(_tid);
    var _foreign = false;
    
    if (_d == "t")
    {
        _foreign = true;
    }
    else if (_d == "o")
    {
        if (_isPlayer)
        {
            gml_Script_scr_he_init();
            var _skill = ds_map_find_value(global.he_skill, _k);
            _foreign = is_undefined(_skill) || _skill < 0 || !gml_Script_scr_he_learned(_skill, _tid);
        }
    }
    else
    {
        _foreign = _isPlayer;
    }
    
    arg0.he_foreign = _foreign;
    
    if (!_foreign)
        arg0.he_from = _tid;
    
    return _foreign;
}
