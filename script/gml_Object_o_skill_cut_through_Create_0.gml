event_inherited();
startcast_sprite_tag = "s_mutilationcast_";
skill = "Cut_Through";
info = ds_list_find_value(global.skill_info_text, 4);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(107);
click_snd = 2005;
target_group = 3805;
