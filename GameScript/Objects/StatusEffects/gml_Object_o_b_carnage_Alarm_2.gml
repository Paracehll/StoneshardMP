stage = 1;
event_inherited();

if (!is_load)
    event_user(11);

with (owner)
{
    if (scr_instance_exists_in_list(6084))
    {
        if (is_player())
        {
            var _enemy_array = scr_enemy_count_player(1, true);
            var _enemy_array_size = array_length(_enemy_array);
            
            if (_enemy_array_size)
            {
                _enemy_array = array_shuffle(_enemy_array);
                var _enemy = _enemy_array[0];
                scr_attack(_enemy);
            }
        }
        else if (scr_tile_distance_min(id, target) == 1)
        {
            scr_attack(target);
        }
    }
}
