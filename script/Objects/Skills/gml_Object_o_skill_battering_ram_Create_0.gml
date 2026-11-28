event_inherited();
startcast_sprite_tag = "s_counteroffensive_cast_";
skill = "Battering_Ram";
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "Vitality"), ds_map_find_value(global.attribute, "EVS"));
scr_skill_atr(107);
click_snd = 2524;
target_group = 3805;
filter = scr_line_filter;
delete_on_line = true;
