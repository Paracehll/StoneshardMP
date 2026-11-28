event_inherited();
skill = "Whirlwind";
info = ds_list_find_value(global.skill_info_text, 11);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
startcast_sprite_tag = "s_whirlwind_";
click_snd = 2093;
scr_skill_atr(33);
target_group = 3805;
