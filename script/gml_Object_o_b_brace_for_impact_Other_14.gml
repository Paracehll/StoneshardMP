event_inherited();

with (target)
    scr_guiAnimation_ext(x, y, 14483);

var _fmb = 1.5 * owner.AGL;
var _hit_chance = -(5 + (0.5 * owner.PRC));
var _armor_piercing = -(5 + (2 * owner.Vitality));
var _bodypart_damage = -25;
var _body_armor;

if (is_player(owner))
    _body_armor = scr_body_get_weight();
else
    _body_armor = owner.Armor_Type;

with (attacker)
{
    Hit_Chance += _hit_chance;
    FMB += _fmb;
    Armor_Piercing += _armor_piercing;
    
    if (_body_armor == "Medium")
        Bodypart_Damage += _bodypart_damage;
}
