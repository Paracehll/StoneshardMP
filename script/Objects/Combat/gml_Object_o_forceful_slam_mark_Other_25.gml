if (!instance_exists(owner))
    exit;

var _crt = math_round((0.5 * owner.AGL) + (0.5 * owner.STR));
var _wd = math_round(25 + owner.PRC);
var _weapon_damage = 0;

with (target)
{
    if (scr_instance_exists_in_list(5918))
    {
        _crt *= 2;
        _weapon_damage += _wd;
    }
    else if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5917))
    {
        _weapon_damage += _wd;
    }
}

with (owner)
{
    CRT += _crt;
    Weapon_Damage += _weapon_damage;
}
