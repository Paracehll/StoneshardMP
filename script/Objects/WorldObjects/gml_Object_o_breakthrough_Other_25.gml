var _Blunt_Damage = (6 + (0.25 * owner.Block_PowerMax)) * scr_surprice_on_rush();
var _hit_chance = 65 + (2 * owner.PRC);
var _crt = 0.1 * owner.PRR * scr_surprice_on_rush();

with (owner)
{
    Hit_Chance = _hit_chance;
    Blunt_Damage = _Blunt_Damage;
    CRT = _crt;
    Knockback_Chance = 0;
    Stagger_Chance = 0;
    Bleeding_Chance = 0;
}
