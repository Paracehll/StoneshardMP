var _damage = math_round(owner.AGL + owner.PRC);
var _bleed_chance = math_round(55 + (2 * owner.STR));

with (owner)
{
    Bleeding_Chance = _bleed_chance;
    Weapon_Damage += _damage;
}
