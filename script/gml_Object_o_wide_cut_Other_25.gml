var _wd = math_round(-30 + owner.PRC);
var _armor_piercing = math_round(5 + owner.STR + owner.AGL);
var _bleed_chance = math_round(60 + owner.STR + owner.PRC);

with (owner)
{
    Bleeding_Chance += _bleed_chance;
    Weapon_Damage += _wd;
    Armor_Piercing += _armor_piercing;
}
