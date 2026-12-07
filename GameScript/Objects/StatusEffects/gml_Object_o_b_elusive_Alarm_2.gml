if (!is_load)
{
    stage = 5;
    
    with (target)
        scr_guiAnimation_ext(x, y, 1872);
}

event_inherited();
event_user(5);

if (instance_exists(owner) && !is_load)
{
    var _fmb = 0.5 * owner.AGL;
    
    if (is_player(target))
    {
        with (o_enemy)
        {
            if (scr_tile_distance(id, other.target) == 1)
                scr_temp_effect_update(other.object_index, id, "FMB", _fmb, 5, 1);
        }
    }
    else
    {
        with (target)
        {
            var _array = scr_enemy_count_around(1, false, false, true);
            
            for (var i = 0; i < array_length(_array); i++)
            {
                var _target = _array[i];
                scr_temp_effect_update(other.object_index, _target, "FMB", _fmb, 10, 1);
            }
        }
    }
}
