event_inherited();
skill = "Will_To_Survive";
info = ds_list_find_value(global.skill_info_text, 22);
ds_list_add(attribute, ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "WIL"));
scr_skill_atr(10);
