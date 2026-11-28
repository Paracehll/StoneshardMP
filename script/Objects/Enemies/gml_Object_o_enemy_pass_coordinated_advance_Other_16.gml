event_inherited();
var _target_array = [];

with (owner)
    _target_array = scr_enemy_find_ally_target(true, false);

var _count = array_length(_target_array);

if (_count > 0)
{
    var _wd = 7.5 * _count;
    var _crt = 7.5 * _count;
    
    with (owner)
    {
        scr_temp_effect_update(other.object_index, id, "Weapon_Damage", _wd, 1, 1);
        scr_temp_effect_update(other.object_index, id, "CRT", _crt, 1, 1);
    }
    
    for (var i = 0; i < _count; i++)
    {
        var _target = _target_array[i];
        
        with (_target)
        {
            if (HP >= 1)
            {
                scr_temp_effect_update(other.object_index, id, "Weapon_Damage", _wd, 1, 1);
                scr_temp_effect_update(other.object_index, id, "CRT", _crt, 1, 1);
            }
        }
    }
}
