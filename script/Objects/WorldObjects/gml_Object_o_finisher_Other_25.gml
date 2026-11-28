var _bd = 2.5 * owner.AGL;
var _crt = 1.5 * owner.STR;
var _fmb = -2 * owner.PRC;
var _manasteal = 5 * owner.WIL;

with (owner)
{
    Bodypart_Damage += _bd;
    CRT += _crt;
    FMB += _fmb;
    Manasteal += _manasteal;
}
