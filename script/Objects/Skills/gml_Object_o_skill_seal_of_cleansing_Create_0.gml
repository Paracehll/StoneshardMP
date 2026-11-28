event_inherited();
startcast_sprite_tag = "s_sealofcleansing_cast_";
skill = "Seal_of_Cleansing";
target_group = 3804;
self_cast = true;
ds_list_add(attribute, ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "WIL"), ds_map_find_value(global.attribute, "Bonus_Range"));
scr_skill_atr(1);
ignore_interact = true;
click_snd = 570;
