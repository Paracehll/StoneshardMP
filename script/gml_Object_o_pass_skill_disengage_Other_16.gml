event_inherited();

if (is_open && instance_exists(owner))
{
    ds_map_replace(data, "Magic_Resistance", math_round(max(0, 0.2 * owner.EVS)));
    ds_map_replace(data, "Nature_Resistance", math_round(max(0, 0.2 * owner.EVS)));
    var _enemy_array;
    
    if (is_enemy_skill)
        _enemy_array = scr_enemy_count_around(1, false, false, true, owner);
    else
        _enemy_array = scr_enemy_count_player(1, true);
    
    var _size = array_length(_enemy_array);
    
    for (var i = 0; i < _size; i++)
    {
        with (_enemy_array[i])
        {
            if (scr_tile_distance_min(other.owner, id) <= 1)
            {
                scr_temp_incr_atr("FMB", 3, 1, id, id);
                scr_temp_incr_atr("Hit_Chance", -3, 1, id, id);
                scr_temp_incr_atr("CRT", -3, 1, id, id);
            }
        }
    }
}
