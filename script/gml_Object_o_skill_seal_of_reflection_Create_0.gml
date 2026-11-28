event_inherited();
startcast_sprite_tag = "s_sealofreflection_cast_";
skill = "Seal_of_Reflection";
target_group = 3804;
self_cast = true;
scr_skill_atr(1);
ds_list_add(attribute, ds_map_find_value(global.attribute, "Bonus_Range"));
ignore_interact = true;
click_snd = 2410;
