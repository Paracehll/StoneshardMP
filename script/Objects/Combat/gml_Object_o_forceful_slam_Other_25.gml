var _damage = 0;
var _buff = -4;

with (owner)
{
    Weapon_Damage -= 50;
    Immob_Chance += 75;
    Knockback_Chance -= 200;
    _buff = scr_instance_exists_in_list(6084);
}

if (_buff)
{
    with (_buff)
        duration++;
    
    scr_temp_effect_update(object_index, target, "Blunt_Resistance", -10, 3);
}
