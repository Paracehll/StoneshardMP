event_inherited();
info = ds_list_find_value(global.skill_info_text, 5);
scr_skill_atr("respite");
attributes_names_to_open = ["AGL", "PRC", "WIL"];
attributes_value_to_open = 8;
level_to_open = 10;
tier_to_open = global.maces_tier1;
weapon = "mace";
ds_list_add(attribute, ds_map_find_value(global.attribute, "WIL"));
