event_inherited();
startcast_sprite_tag = "s_sealofshackles_cast_";
skill = "Seal_of_Shackles";
self_cast = true;
target_group = 3804;
ds_list_add(attribute, ds_map_find_value(global.attribute, "WIL"), ds_map_find_value(global.attribute, "Bonus_Range"));
ignore_interact = true;
scr_skill_atr(1);
click_snd = 2164;
