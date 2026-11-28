if (instance_exists(owner))
{
    var _crt = (0.25 * owner.STR) + (0.25 * owner.AGL);
    var _wd = owner.PRC;
    var _stagger = 70 + owner.AGL + owner.STR;
    var _distance = distance;
    
    with (owner)
    {
        Weapon_Damage += (_wd * _distance);
        CRT += (_crt * _distance);
        Stagger_Chance += _stagger;
    }
}
