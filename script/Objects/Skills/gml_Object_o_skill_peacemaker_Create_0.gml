event_inherited();
skill = "Peacemaker";
info = ds_list_find_value(global.skill_info_text, 13);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(142);
startcast_sprite_tag = "s_peacemakercast_";
filter = scr_path_filter;
click_snd = 1207;
