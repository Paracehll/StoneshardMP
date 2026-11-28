if (is_open && instance_exists(owner))
{
    var _mrc = 0;
    var _enemy_array;
    
    if (is_enemy_skill)
        _enemy_array = scr_enemy_count_around(owner.VSN, false, false, true, owner);
    else
        _enemy_array = scr_enemy_count_player(owner.VSN, true);
    
    var _size = array_length(_enemy_array);
    
    for (var i = 0; i < _size; i++)
    {
        with (_enemy_array[i])
        {
            if (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587))
                _mrc += 3;
        }
    }
    
    ds_map_replace(data, "Miracle_Chance", _mrc);
}

event_inherited();
