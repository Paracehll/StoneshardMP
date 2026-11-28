event_inherited();
scr_skill_atr("thaumaturgy");
attributes_names_to_open = ["WIL"];
attributes_value_to_open = 14;
level_to_open = 16;
tier_to_open = global.magic_mastery_tier1;
class = "spell";
ds_list_add(attribute, ds_map_find_value(global.attribute, "WIL"));
