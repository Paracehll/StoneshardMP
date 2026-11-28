var _crt = math_round((0.5 * owner.AGL) + (0.5 * owner.STR));
var _bodydamage = math_round(20 + (3 * owner.PRC));

with (owner)
{
    CRT += _crt;
    Bodypart_Damage += _bodydamage;
}
