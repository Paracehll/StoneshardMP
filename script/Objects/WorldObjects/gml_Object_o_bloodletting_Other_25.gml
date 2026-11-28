var _weapon_damage = 5 + owner.STR;
var _bleeding_chacne = 15 + (2 * owner.AGL);

with (owner)
{
    Bleeding_Chance += _bleeding_chacne;
    Weapon_Damage += _weapon_damage;
}
