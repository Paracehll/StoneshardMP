event_inherited();
skill = "Gaping_Wound";
info = ds_list_find_value(global.skill_info_text, 6);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(131);
startcast_sprite_tag = "s_gappingwoundcast_";
click_snd = 62;
target_group = 3805;
