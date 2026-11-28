event_inherited();
scr_skill_atr("residual_charge");
attributes_names_to_open = ["STR", "AGL", "PRC", "WIL"];
ds_list_add(attribute, ds_map_find_value(global.attribute, "WIL"));
attributes_value_to_open = 8;
level_to_open = 10;
tier_to_open = global.electromancy_tier1;
class = "spell";
