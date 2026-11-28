var _skill_wd = 10 + owner.PRC;
var _skill_chance = 20 + (2 * owner.AGL);
var _stagg_chance = 50 + owner.STR;

with (main_owner)
{
    Bleeding_Chance = _skill_chance;
    Weapon_Damage += _skill_wd;
    Stagger_Chance += _stagg_chance;
}
