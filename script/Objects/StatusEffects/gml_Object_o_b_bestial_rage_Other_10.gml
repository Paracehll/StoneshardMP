event_inherited();

if (scr_chance_value(66))
{
    with (owner)
    {
        var _target = instance_nearest(x, y, o_unit);
        
        if (scr_tile_distance(_target, id) == 1)
            target = _target;
    }
}
