if (is_open)
{
    if (scr_is_weapon_type_any_hand("sword") || is_enemy_skill)
    {
        var _crt = 1.5;
        var _wdmg = 3;
        var _manasteal = 3;
        var _count = scr_instance_in_list(5902, target.buffs, false);
        var _bleed_count = scr_instance_in_list(6043, target.buffs, false);
        _count += _bleed_count;
        
        if (_count > 0)
        {
            with (owner)
            {
                CRT += (_crt * _count);
                Weapon_Damage += (_wdmg * _count);
                Manasteal += (_manasteal * _count);
            }
        }
    }
}
