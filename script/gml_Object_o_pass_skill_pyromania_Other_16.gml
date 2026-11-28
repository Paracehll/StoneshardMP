event_inherited();

if (is_open && instance_exists(owner))
{
    var count = 0;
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
            if (scr_instance_exists_in_list(5912) && scr_tile_distance_min(other.owner, id) <= other.owner.VSN)
                count++;
        }
    }
    
    with (owner)
    {
        if (count > 0)
        {
            scr_temp_incr_atr("MP_Restoration", 20 * count, 1, id, id);
            scr_temp_incr_atr("Miscast_Chance", -10 * count, 1, id, id);
            scr_temp_incr_atr("Cooldown_Reduction", -10 * count, 1, id, id);
        }
    }
}
