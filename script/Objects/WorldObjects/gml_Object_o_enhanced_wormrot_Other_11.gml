var _length = 0;

if (instance_exists(owner))
{
    Unholy_Damage = 13;
    Caustic_Damage = 13;
}

var _target_array;

with (owner)
{
    _target_array = scr_get_target_array();
    _length = array_length(_target_array);
}

for (var i = 0; i < _length; i++)
{
    var _target = _target_array[i];
    
    with (_target)
        last_attacker = other.owner;
    
    scr_damage_with_calc(_target, true, 0, id, true);
}
