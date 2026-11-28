event_inherited();
skill = "First_Aid";
ds_list_add(attribute, ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "WIL"));
info = ds_list_find_value(global.skill_info_text, 21);
scr_skill_atr(10);
