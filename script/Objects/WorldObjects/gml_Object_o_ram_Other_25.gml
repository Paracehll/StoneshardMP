var _blunt_Damage = (8 + (0.3 * owner.Block_PowerMax)) * scr_surprice_on_rush();
var _crt = 0.2 * owner.PRR * scr_surprice_on_rush();
var _hit_chance = 80 + (2 * owner.PRC);
var _knockback = 60 + (2 * owner.STR);

with (owner)
{
    Blunt_Damage = _blunt_Damage;
    Daze_Chance = 0;
    CRT = _crt;
    Hit_Chance = _hit_chance;
    Knockback_Chance = _knockback;
    Bleeding_Chance = 0;
}
