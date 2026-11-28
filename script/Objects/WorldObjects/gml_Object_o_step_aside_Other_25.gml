var _wd = owner.PRC + owner.AGL;
var _knockback = 40 + owner.STR + owner.AGL;

with (owner)
{
    Weapon_Damage += _wd;
    Knockback_Chance += _knockback;
    CRT = 0;
}
