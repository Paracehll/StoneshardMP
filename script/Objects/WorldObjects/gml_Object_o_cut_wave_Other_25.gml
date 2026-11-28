var _bleed_chance = 35 + (2 * owner.STR);
var _damage = 15 + (2 * owner.AGL);

with (owner)
{
    Bleeding_Chance += _bleed_chance;
    Bodypart_Damage += _damage;
}
