event_inherited();
scr_skill_atr("right_on_target");
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "WIL"));
attributes_names_to_open = ["AGL", "PRC"];
attributes_value_to_open = 8;
level_to_open = 10;
tier_to_open = global.combat_tier1;
