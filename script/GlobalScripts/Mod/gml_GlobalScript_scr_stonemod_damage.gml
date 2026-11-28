function scr_stonemod_damage(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    if (!instance_exists(arg0))
        return 0;
    
    var _labels = ds_map_create();
    var _logNames = variable_global_exists("actionsLogDamages") ? global.actionsLogDamages : -1;
    var _rest = arg6;
    
    while (string_length(_rest) > 0)
    {
        var _end = string_pos("|", _rest);
        var _pair = _rest;
        
        if (_end > 0)
        {
            _pair = string_copy(_rest, 1, _end - 1);
            _rest = string_delete(_rest, 1, _end);
        }
        else
        {
            _rest = "";
        }
        
        var _equals = string_pos("=", _pair);
        
        if (_equals > 0 && _logNames != -1)
        {
            var _key = string_copy(_pair, 1, _equals - 1);
            ds_map_set(_labels, _key, ds_map_find_value(_logNames, _key));
            ds_map_set(_logNames, _key, string_delete(_pair, 1, _equals));
        }
    }
    
    var _done = 0;
    
    with (instance_create_depth(arg0.x, arg0.y, arg0.depth, o_damage_dealer))
    {
        target = arg0;
        
        if (instance_exists(arg1))
        {
            owner = arg1;
            name = scr_actionsLogGetName(arg1);
        }
        
        if (arg5 != "")
            name = arg5;
        
        default_log = arg4;
        Armor_Piercing = arg3;
        _rest = arg2;
        
        while (string_length(_rest) > 0)
        {
            var _end = string_pos("|", _rest);
            var _pair = _rest;
            
            if (_end > 0)
            {
                _pair = string_copy(_rest, 1, _end - 1);
                _rest = string_delete(_rest, 1, _end);
            }
            else
            {
                _rest = "";
            }
            
            var _equals = string_pos("=", _pair);
            
            if (_equals > 0)
                variable_instance_set(id, string_copy(_pair, 1, _equals - 1), real(string_delete(_pair, 1, _equals)));
        }
        
        event_user(0);
        _done = damage;
    }
    
    var _swapped = ds_map_find_first(_labels);
    
    while (!is_undefined(_swapped))
    {
        var _was = ds_map_find_value(_labels, _swapped);
        
        if (is_undefined(_was))
            ds_map_delete(_logNames, _swapped);
        else
            ds_map_set(_logNames, _swapped, _was);
        
        _swapped = ds_map_find_next(_labels, _swapped);
    }
    
    ds_map_destroy(_labels);
    return _done;
}
