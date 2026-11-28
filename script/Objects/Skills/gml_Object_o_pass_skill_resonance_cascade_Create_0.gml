event_inherited();
scr_skill_atr("resonance_cascade");
attributes_names_to_open = ["PRC", "WIL"];
attributes_value_to_open = 20;
level_to_open = 22;
tier_to_open = global.electromancy_tier1;
class = "spell";
save_counter = 1;
ds_list_add(attribute, ds_map_find_value(global.attribute, "Magic_Power"), ds_map_find_value(global.attribute, "Electromantic_Power"));
