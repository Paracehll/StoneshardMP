event_inherited();
var _percent_hp = scr_percent_hp(0.01, owner);
ds_map_replace(data, "Weapon_Damage", -_percent_hp);
ds_map_replace(data, "Magic_Power", -_percent_hp);
