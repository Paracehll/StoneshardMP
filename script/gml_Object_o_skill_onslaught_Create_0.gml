event_inherited();
skill = "Onslaught";
startcast_sprite_tag = "s_onslaughtcast_";
info = ds_list_find_value(global.skill_info_text, 5);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(115);
target_group = 3805;
filter = scr_water_filter;
click_snd = 2209;
