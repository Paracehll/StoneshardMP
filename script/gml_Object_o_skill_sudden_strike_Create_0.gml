event_inherited();
startcast_sprite_tag = "s_suddenstrike_";
skill = "Sudden_Strike";
ds_list_add(attribute, ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
target_group = 3805;
info = ds_list_find_value(global.skill_info_text, 24);
scr_skill_atr(79);
click_snd = 2063;
filter = scr_path_raycast_filter;
