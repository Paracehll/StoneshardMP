event_inherited();
skill = "Intransigence";
info = ds_list_find_value(global.skill_info_text, 15);
ds_list_add(attribute, ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "WIL"));
scr_skill_atr(26);
startcast_sprite_tag = "s_intrancigence_";
target_group = 3805;
