event_inherited();
var _target_array = array_create(0);

with (owner)
    _target_array = scr_enemy_find_ally_target(true, false);

var _count = array_length(_target_array);

if (_count > 0)
{
    for (var i = 0; i < _count; i++)
    {
        var _target = _target_array[i];
        
        with (_target)
            scr_map_kd_decrease();
    }
}
