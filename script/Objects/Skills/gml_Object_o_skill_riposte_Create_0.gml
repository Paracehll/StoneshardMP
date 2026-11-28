event_inherited();
target_group = 3805;
skill = "Riposte";
info = ds_list_find_value(global.skill_info_text, 7);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(123);
