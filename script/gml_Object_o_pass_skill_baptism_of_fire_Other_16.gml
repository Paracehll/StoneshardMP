event_inherited();

if (is_open && instance_exists(owner))
{
    __dsDebuggerMapClear(data);
    
    if (save_counter == 0)
        ds_map_add(data, "Fire_Resistance", 33);
    else
        save_counter--;
    
    var _fire_count = 0;
    var _owner = owner;
    var _vsn = owner.VSN;
    var _enemy_array;
    
    if (is_enemy_skill)
        _enemy_array = scr_enemy_count_around(_vsn, false, false, true, owner);
    else
        _enemy_array = scr_enemy_count_player(_vsn, true);
    
    var _size = array_length(_enemy_array);
    
    for (var i = 0; i < _size; i++)
    {
        with (_enemy_array[i])
        {
            if (scr_tile_distance_min(_owner, id) <= 1)
                _fire_count++;
        }
    }
    
    with (o_p_fire)
    {
        var _distance = scr_tile_distance(id, _owner);
        
        if (_distance <= _vsn)
            _fire_count += (1 + (_distance <= 1));
    }
    
    if (_fire_count > 0)
        ds_map_add(data, "Pyromantic_Power", 2.5 * _fire_count);
}
