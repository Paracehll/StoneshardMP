event_inherited();
skill = "Raise_Shield";
info = ds_list_find_value(global.skill_info_text, 10);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "Vitality"));
scr_skill_atr(29);
