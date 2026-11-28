event_inherited();

if (is_sweep)
{
    for (var i = 0; i < array_length(target_array); i++)
    {
        var _target = target_array[i];
        
        if (scr_tile_distance(owner, _target) == 1)
        {
            if (scr_chance_value((105 + (2 * owner.STR)) - _target.Knockback_Resistance))
                scr_effect_create(5917, 2, _target, owner);
        }
    }
}
