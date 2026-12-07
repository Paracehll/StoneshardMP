event_inherited();
startcast_sprite_tag = "s_forcefulslamcast_";
skill = "Forceful_Slam";
info = ds_list_find_value(global.skill_info_text, 16);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(25);
click_snd = 1836;
ignore_interact = false;
