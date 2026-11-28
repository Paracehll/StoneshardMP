var _damage = 10 + owner.PRC + owner.AGL;
var _armor_piercing = 5 + (0.5 * owner.AGL) + (0.5 * owner.STR);

with (owner)
{
    Weapon_Damage += _damage;
    Armor_Piercing += _armor_piercing;
}
