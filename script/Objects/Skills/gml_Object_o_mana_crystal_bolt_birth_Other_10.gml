if (!is_execute && instance_exists(owner))
{
    var _target_array;
    
    with (owner)
    {
        _target_array = other.target_array;
        var _size = array_length(_target_array);
        _count = 0;
        var _owner_target = (object_index == o_mana_crystal) ? owner.target : target;
        var i = _size - 1;
        
        while (i >= 0)
        {
            var _inst = _target_array[i];
            
            if (!instance_exists(_inst))
                array_delete(_target_array, i, 1);
            
            i--;
        }
        
        _size = array_length(_target_array);
        
        if (_size == 0)
        {
            if (!is_player(owner) && instance_exists(_owner_target) && instance_is(_owner_target, 3804))
            {
                array_push(_target_array, _owner_target);
            }
            else
            {
                var _include_npc = is_player(owner) ? false : true;
                
                if (!_include_npc)
                {
                    with (o_NPC)
                    {
                        if (!is_neutral && is_player_enemy)
                        {
                            _include_npc = true;
                            break;
                        }
                    }
                }
                
                _target_array = scr_enemy_count_around(range, false, false, true, id, _include_npc);
                var _filter_array = [];
                _size = array_length(_target_array);
                
                for (i = 0; i < _size; i++)
                {
                    var _enemy = _target_array[i];
                    
                    if (instance_exists(_enemy) && _enemy.Arcane_Resistance < 100)
                        array_push(_filter_array, _enemy);
                }
                
                if (array_length(_filter_array) > 0)
                    _target_array = _filter_array;
            }
        }
        
        _size = array_length(_target_array);
        
        if (max_target_count == 3)
        {
            _target_array = array_shuffle(_target_array);
        }
        else
        {
            var _sort_function = function(arg0, arg1)
            {
                if (is_player(owner))
                {
                    var hostile_a = arg0.state == "attack";
                    var hostile_b = arg1.state == "attack";
                    
                    if (hostile_a != hostile_b)
                        return hostile_b - hostile_a;
                }
                
                var _hp_a = arg0.HP;
                var _hp_b = arg1.HP;
                
                if (_hp_a != _hp_b)
                    return sign(_hp_a - _hp_b);
                
                return sign(scr_tile_distance(owner, arg0) - scr_tile_distance(owner, arg1));
            };
            
            array_sort(_target_array, _sort_function);
        }
        
        if (_size < max_target_count)
        {
            repeat (max_target_count - _size)
                array_push(_target_array, other.target);
        }
    }
    
    scr_audio_play_at(1966);
    target_array = _target_array;
    var _count = owner.max_target_count - 1;
    
    if (array_length(target_array) > _count)
        target = target_array[_count];
    
    event_user(1);
    is_execute = true;
    
    with (owner)
        max_target_count = 1;
}
