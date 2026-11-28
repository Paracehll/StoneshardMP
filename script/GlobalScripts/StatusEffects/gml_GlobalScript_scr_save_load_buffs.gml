function saveSelfBuffs(arg0 = undefined)
{
    if (__is_undefined(arg0))
        arg0 = __dsDebuggerListCreate();
    
    __dsDebuggerListClear(arg0);
    var _size = ds_list_size(buffs);
    
    for (var i = 0; i < _size; i++)
    {
        var _buff = ds_list_find_value(buffs, i);
        
        if (instance_exists(_buff))
        {
            with (_buff)
            {
                if (can_save)
                {
                    var _owner_position = "";
                    var _owner = owner;
                    
                    if (instance_exists(_owner))
                        _owner_position = is_player(_owner) ? "player" : (string(_owner.x) + "/" + string(_owner.y));
                    
                    var _source = source;
                    
                    if (_source != -4)
                        _source = object_get_name(_source);
                    
                    ds_list_add(arg0, object_get_name(object_index), duration, stage, _owner_position, atr, param, _source, save_counter);
                }
            }
        }
    }
    
    return arg0;
}

function loadSelfBuffs(arg0)
{
    var _size = ds_list_size(arg0);
    var _isPlayer = is_player();
    
    for (var i = 0; i < _size; i += 8)
    {
        var _obj = __asset_get_index(ds_list_find_value(arg0, i));
        
        if (_obj == -1)
            continue;
        
        var _duration = ds_list_find_value(arg0, i + 1);
        var _stage = ds_list_find_value(arg0, i + 2);
        var _owner_position = ds_list_find_value(arg0, i + 3);
        var _save_counter = ds_list_find_value(arg0, i + 7);
        
        if (_duration > 0 && !_isPlayer)
            _duration++;
        
        if (_obj == 6171)
        {
            var _source = ds_list_find_value(arg0, i + 6);
            
            if (_source != -4)
            {
                _source = __asset_get_index(_source);
                
                if (_source == -1)
                    _source = object_index;
            }
            
            with (scr_temp_incr_atr(ds_list_find_value(arg0, i + 4), ds_list_find_value(arg0, i + 5), _duration, id, id, false, false, _source, _stage, true))
                save_counter = _save_counter;
        }
        else
        {
            with (scr_effect_create(_obj, _duration, id, id, _stage, false, false, true, _owner_position))
            {
                duration = _duration;
                stage = _stage;
                save_counter = _save_counter;
                event_user(5);
            }
        }
    }
}
