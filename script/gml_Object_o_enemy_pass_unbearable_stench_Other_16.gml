event_inherited();
var _count = 1;

with (owner)
{
    with (object_index)
    {
        if (id != other.id && scr_tile_distance(id, other.id) <= 1)
            _count++;
    }
    
    if (scr_chance_value(33 / _count))
    {
        var _enemy = scr_enemy_count_around(1, false, false, true);
        
        for (var i = 0; i < array_length(_enemy); i++)
        {
            with (_enemy[i])
                scr_effect_create(5951, 1, id, id);
        }
    }
}
