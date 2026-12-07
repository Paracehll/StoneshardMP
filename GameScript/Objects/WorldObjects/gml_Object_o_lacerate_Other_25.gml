var _Bodypart_Damage = 30 + (3 * owner.STR);
var _Bleeding_Chance = 20 + (2 * owner.AGL) + (2 * owner.PRC);

with (owner)
{
    Bodypart_Damage = _Bodypart_Damage;
    Bleeding_Chance = _Bleeding_Chance;
}
