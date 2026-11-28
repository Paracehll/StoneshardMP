event_inherited();
startcast_sprite_tag = "s_executioncast_";
skill = "Execution";
info = ds_list_find_value(global.skill_info_text, 4);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "WIL"));
scr_skill_atr(110);
target_group = 3805;
click_snd = 2005;
