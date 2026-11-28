event_inherited();
var _dmg = 1;

if (scr_instance_exists_in_list(3410, target.buffs))
    _dmg = 0.7;

ds_map_replace(data, "Pure_Damage_Self", bleeding_damage * _dmg);
