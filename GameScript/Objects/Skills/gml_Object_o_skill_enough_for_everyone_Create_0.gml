event_inherited();
skill = "Enough_For_Everyone";
info = ds_list_find_value(global.skill_info_text, 11);
startcast_sprite_tag = "s_enoughforeveryone_";
ds_list_add(attribute, ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "Vitality"));
target_group = 3805;
scr_skill_atr(33);
click_snd = 2089;
