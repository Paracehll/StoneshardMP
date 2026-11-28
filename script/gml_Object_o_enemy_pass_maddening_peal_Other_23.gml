event_inherited();

with (owner)
{
    var _target_array = scr_enemy_count_around(18, false, false, true);
    var _length = array_length(_target_array);
    
    for (var i = 0; i < _length; i++)
    {
        var _target = _target_array[i];
        
        if (scr_chance_value(66 - _target.Psionic_Resistance))
        {
            if (scr_chance_value(50))
                scr_effect_create(5922, 3, _target, id);
            else
                scr_effect_create(5930, 6, _target, id);
        }
    }
}
