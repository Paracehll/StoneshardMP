event_inherited();
skill = "Hail_of_Blows";
info = ds_list_find_value(global.skill_info_text, 13);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "WIL"));
scr_skill_atr(139);
startcast_sprite_tag = "s_hailofblowscast_";
click_snd = 1207;
target_group = 3805;
