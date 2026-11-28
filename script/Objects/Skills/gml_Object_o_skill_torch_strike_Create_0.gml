event_inherited();
skill = "Torch_Strike";
scr_skill_atr();
can_learn = true;
info = ds_list_find_value(global.skill_info_text, 25);
ds_list_add(attribute, ds_map_find_value(global.attribute, "Hit_Chance"), ds_map_find_value(global.attribute, "AGL"));
