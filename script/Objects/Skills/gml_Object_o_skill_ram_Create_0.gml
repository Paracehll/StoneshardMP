event_inherited();
skill = "Ram";
info = ds_list_find_value(global.skill_info_text, 10);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "PRR"), ds_map_find_value(global.attribute, "Block_Power"));
scr_skill_atr(101);
startcast_sprite_tag = "s_ramcast_";
click_snd = 1228;
target_group = 3805;
