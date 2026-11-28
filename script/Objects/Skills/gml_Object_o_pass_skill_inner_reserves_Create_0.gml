event_inherited();
scr_skill_atr("inner_reserves");
save_counter = 0;
attributes_names_to_open = ["Vitality", "WIL"];
attributes_value_to_open = 8;
level_to_open = 10;
tier_to_open = global.athletics_tier1;
ds_list_add(attribute, ds_map_find_value(global.attribute, "WIL"), ds_map_find_value(global.attribute, "Vitality"));
