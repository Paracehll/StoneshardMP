if (!instance_exists(o_player))
    exit;

event_inherited();
var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
Piercing_Damage = 12 * _crit;
Unholy_Damage = 10 * _crit;
Armor_Piercing = 40;
scr_skill_damage();
