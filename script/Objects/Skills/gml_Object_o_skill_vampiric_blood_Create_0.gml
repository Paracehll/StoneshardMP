event_inherited();
skill = "Vampiric_Blood";
scr_skill_atr();
can_learn = true;
ds_list_add(attribute, ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "AGL"));
