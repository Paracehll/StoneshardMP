event_inherited();

if (is_open)
{
    var _enemy_array = [];
    
    if (!is_enemy_skill)
    {
        with (o_enemy)
        {
            if (scr_tile_distance(id, 5376) <= 5 && state != "KO" && !is_neutral)
                array_push(_enemy_array, id);
        }
    }
    else
    {
        with (owner)
            array_push(_enemy_array, target);
    }
    
    var _size = array_length(_enemy_array);
    
    for (var i = 0; i < _size; i++)
    {
        target = _enemy_array[i];
        
        if (instance_exists(target))
            scr_effect_update(6006, target, 8, 4);
    }
}
