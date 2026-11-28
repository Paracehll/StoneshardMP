var pain = scr_atr("Pain");
ds_map_replace(data, "Hit_Chance", 15 * pain);
ds_map_replace(data, "Weapon_Damage", 30 * pain);
ds_map_replace(data, "FMB", -5 * pain);
ds_map_replace(data, "Pain", 5 * pain);
event_inherited();
