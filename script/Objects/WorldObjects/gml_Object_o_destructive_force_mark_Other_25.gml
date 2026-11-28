if (!instance_exists(owner))
    exit;

var _bonus = 1;

with (target)
{
    if (scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5917) || scr_instance_exists_in_list(5930))
        _bonus = 2;
}

with (owner)
{
    Weapon_Damage += (33 * _bonus);
    Bodypart_Damage += (33 * _bonus);
    Stun_Chance += (66 * _bonus);
}
