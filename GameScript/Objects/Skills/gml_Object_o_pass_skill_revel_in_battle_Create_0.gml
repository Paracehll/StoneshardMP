event_inherited();
info = ds_list_find_value(global.skill_info_text, 16);
scr_skill_atr("revel_in_battle");
attributes_names_to_open = ["STR", "AGL", "PRC", "WIL"];
attributes_value_to_open = 14;
level_to_open = 16;
tier_to_open = global.greatmaces_tier1;
weapon = "2hmace";
ds_list_add(attribute, ds_map_find_value(global.attribute, "WIL"));
