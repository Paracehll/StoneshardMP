ds_map_add(data, "Psionic_Damage", 2);
ds_map_replace(text_map, "Disable_Chance", 45 + (3 * owner.WIL));
event_inherited();
