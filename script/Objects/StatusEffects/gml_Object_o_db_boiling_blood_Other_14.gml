event_inherited();

if (instance_exists(owner))
    Unholy_Damage = 3;

Armor_Piercing = 100;
var _bodypart = "";

with (target)
    _bodypart = scr_choose_body_part();

scr_damage_with_calc(target);
scr_BodyPartHit(target, 3, _bodypart);
