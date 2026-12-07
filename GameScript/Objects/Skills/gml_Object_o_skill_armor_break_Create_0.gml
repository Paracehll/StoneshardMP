event_inherited();
startcast_sprite_tag = "s_armorbreakcast_";
skill = "Armor_Break";
info = ds_list_find_value(global.skill_info_text, 5);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(116);
target_group = 3805;
click_snd = 26;
