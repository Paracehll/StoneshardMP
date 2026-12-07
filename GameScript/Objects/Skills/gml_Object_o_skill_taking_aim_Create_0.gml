event_inherited();
skill = "Taking_Aim";
info = ds_list_find_value(global.skill_info_text, 8);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(147);
ignore_interact = true;
