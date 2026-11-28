function scr_temp_effect_count(arg0, arg1, arg2 = -4)
{
    var _count = 0;
    
    with (arg1)
    {
        if (!object_is_ancestor(object_index, o_unit))
            return _count;
        
        if (ds_exists(buffs, ds_type_list))
        {
            var _size = ds_list_size(buffs);
            
            for (var i = 0; i < _size; i++)
            {
                var _eff = ds_list_find_value(buffs, i);
                
                if (instance_exists(_eff))
                {
                    if (_eff.source == arg0 && (arg2 == -4 || _eff.atr == arg2))
                        _count++;
                }
            }
        }
    }
    
    return _count;
}

function scr_temp_effect_update(arg0, arg1, arg2 = -4, arg3 = 0, arg4 = 1, arg5 = 1, arg6 = false)
{
    var _he_from = gml_Script_scr_he_applier(arg1, arg0, -1, arg2, arg3);
    
    with (arg1)
    {
        if (!object_is_ancestor(object_index, o_unit))
        {
            var _count = -4;
            return _count;
        }
        
        var _effect_count = 0;
        var _isPlayer = is_player();
        
        if (ds_exists(buffs, ds_type_list))
        {
            var _size = ds_list_size(buffs);
            
            for (var i = 0; i < _size; i++)
            {
                var _eff = ds_list_find_value(buffs, i);
                
                if (instance_exists(_eff))
                {
                    if (_eff.source == arg0 && _eff.atr == arg2)
                    {
                        _eff.duration = arg4 + !buffs_is_change;
                        _effect_count++;
                    }
                }
            }
            
            if (_effect_count < arg5)
            {
                var _he_e = scr_temp_incr_atr(arg2, arg3, arg4, id, id, true, arg6, arg0);
                
                if (instance_exists(_he_e))
                {
                    _he_e.he_from = _he_from;
                    _he_e.he_foreign = _he_from == -4 || !is_player(_he_from);
                }
            }
        }
    }
}

function scr_temp_effect_duration(arg0, arg1, arg2 = -4, arg3 = 1)
{
    with (arg1)
    {
        if (!object_is_ancestor(object_index, o_unit))
        {
            var _count = 0;
            return _count;
        }
        
        var _effect_count = 0;
        
        if (ds_exists(buffs, ds_type_list))
        {
            var _size = ds_list_size(buffs);
            
            for (var i = 0; i < _size; i++)
            {
                var _eff = ds_list_find_value(buffs, i);
                
                if (instance_exists(_eff))
                {
                    if (_eff.source == arg0 && _eff.atr == arg2)
                    {
                        _eff.duration = arg3 + !buffs_is_change;
                        _effect_count++;
                    }
                }
            }
        }
    }
}
