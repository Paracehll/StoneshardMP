var _skill_crt = owner.STR;
var _skill_wd = owner.AGL + owner.PRC;
var _skill_stagger = 55 + owner.AGL + owner.STR;

with (owner)
{
    CRT += _skill_crt;
    Weapon_Damage += _skill_wd;
    Stagger_Chance += _skill_stagger;
    Manasteal += 100;
}
