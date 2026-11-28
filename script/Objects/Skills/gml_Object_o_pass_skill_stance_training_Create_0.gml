event_inherited();
scr_skill_atr("stance_training");
target = -4;
attributes_names_to_open = ["AGL", "PRC", "Vitality", "WIL"];
attributes_value_to_open = 14;
level_to_open = 16;
tier_to_open = global.combat_tier1;
ds_list_add(attribute, ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "WIL"));
