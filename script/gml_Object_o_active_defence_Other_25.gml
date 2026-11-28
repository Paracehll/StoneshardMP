var _weapon_damage = math_round(-60 + owner.AGL);
var _stagger_chance = math_round(80 + (2 * owner.PRC));

with (owner)
{
    Weapon_Damage += _weapon_damage;
    Stagger_Chance += _stagger_chance;
}
