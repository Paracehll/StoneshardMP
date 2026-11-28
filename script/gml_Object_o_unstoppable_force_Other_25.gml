var _knockback = math_round(50 + (2 * owner.STR));
var _armor_damage = math_round(30 + (3 * owner.PRC));

with (owner)
{
    Knockback_Chance += _knockback;
    Armor_Damage += _armor_damage;
}
