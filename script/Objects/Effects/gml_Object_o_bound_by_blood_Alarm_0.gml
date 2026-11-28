if (instance_exists(owner))
{
    with (owner)
    {
        scr_effect_create(6118, 6, id, id);
        scr_effect_create(3146, 6, id, id);
        var _target_array = scr_enemy_find_ally_target(true, false);
        var _length = min(3, array_length(_target_array));
        array_shuffle(_target_array);
        
        for (var i = 0; i < _length; i++)
            scr_effect_create(3146, 6, _target_array[i], id);
    }
}

event_inherited();
