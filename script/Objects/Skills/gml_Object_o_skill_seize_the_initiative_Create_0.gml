event_inherited();
startcast_sprite_tag = "s_siezetheinitiative_";
skill = "Seize_the_Initiative";
target_group = 3805;
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
filter = scr_barrier_filter;
scr_skill_atr(79);
click_snd = 2073;
can_scale_range = true;
