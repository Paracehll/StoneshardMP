event_inherited();
startcast_sprite_tag = "s_finishercast_";
skill = "Finisher";
target_group = 3805;
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "WIL"));
filter = scr_line_filter;
scr_skill_atr(79);
click_snd = 2070;
