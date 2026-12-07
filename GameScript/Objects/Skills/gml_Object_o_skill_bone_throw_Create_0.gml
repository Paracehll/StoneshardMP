event_inherited();
skill = "Bone_Throw";
scr_skill_atr();
can_learn = true;
ignore_interact = true;
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "AGL"));
