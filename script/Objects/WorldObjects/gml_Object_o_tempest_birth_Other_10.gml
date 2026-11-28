if (!is_execute && instance_exists(owner) && instance_exists(target))
{
    var _owner = owner.id;
    var _target = target.id;
    var _is_player_owner = is_player(owner);
    
    with (o_skill_aoe_zone)
    {
        if (main_owner == _owner)
            instance_destroy();
    }
    
    is_execute = true;
    var _target_array = [];
    var _target_array_backup = [];
    array_push(_target_array, _target);
    
    with (o_unit)
    {
        if ((visible || !_is_player_owner) && id != _owner && id != _target)
        {
            var _distance = scr_tile_distance(id, _owner);
            
            if (_distance <= _owner.VSN)
            {
                var _state_check = is_hostile || state == "attack" || state == "search" || state == "alarm";
                
                if (_state_check || (!_is_player_owner && faction_key != _owner.faction_key))
                {
                    var _resonance = scr_instance_exists_in_list(4934);
                    var _impulse = scr_instance_exists_in_list(9587);
                    
                    if (_impulse || _resonance)
                        array_push(_target_array, id);
                    else
                        array_push(_target_array_backup, id);
                }
            }
        }
    }
    
    var _size = array_length(_target_array);
    
    if (_size < 3)
    {
        for (var i = 0; i < array_length(_target_array_backup); i++)
        {
            array_push(_target_array, _target_array_backup[i]);
            _size++;
            
            if (_size >= 3)
                break;
        }
    }
    
    _size = array_length(_target_array);
    
    if (_size < 3)
    {
        with (o_abstract_stuff)
        {
            if (is_visible(id) && can_broke && scr_can_be_broken(id) && scr_tile_distance(id, other.target) < 5)
            {
                array_push(_target_array, id);
                _size++;
            }
            
            if (_size >= 3)
                break;
        }
    }
    
    for (var i = 0; i < min(_size, 3); i++)
    {
        _target = _target_array[i];
        create_tempest(_target.x, _target.y, _target);
    }
    
    var _empty_slots = 3 - _size;
    
    if (_empty_slots > 0)
    {
        var _list = __dsDebuggerListCreate();
        var _mass = scr_free_tile_array(target.x, target.y, 5, false, false);
        
        for (var i = 0; i < array_length(_mass); i += 2)
            ds_list_add(_list, string(_mass[i]) + "/" + string(_mass[i + 1]));
        
        ds_list_shuffle(_list);
        ds_list_shuffle(_list);
        _size = min(_empty_slots * 2, ds_list_size(_list));
        
        for (var i = 0; i < _size; i++)
        {
            var _x = string_to_real(string_extract(ds_list_find_value(_list, i), "/", 0));
            var _y = string_to_real(string_extract(ds_list_find_value(_list, i), "/", 1));
            create_tempest(target.x + _x, target.y + _y, -4);
        }
        
        _list = __dsDebuggerListDestroy(_list);
    }
}
