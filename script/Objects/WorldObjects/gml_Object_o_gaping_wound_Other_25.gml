var _skill_armor_piercing = owner.AGL + owner.STR;
var _skill_bleeding_chance = 30 + (2 * owner.PRC);

with (owner)
{
    Armor_Piercing += _skill_armor_piercing;
    Bleeding_Chance += _skill_bleeding_chance;
}
