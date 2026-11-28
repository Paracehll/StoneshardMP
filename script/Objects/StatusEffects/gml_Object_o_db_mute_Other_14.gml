event_inherited();
var _damage = (ds_map_find_value_ext(data, "DMG", 0) * MPcost) / 100;
Arcane_Damage = _damage;
scr_damage_with_calc(target, true, 0, id, true);
