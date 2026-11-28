event_inherited();
startcast_sprite_tag = "s_ManaCrystal_cast_";
skill = "Mana_Crystal";
ignore_interact = true;
ds_list_add(attribute, ds_map_find_value(global.attribute, "Magic_Power"), ds_map_find_value(global.attribute, "Arcanistic_Power"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "WIL"), ds_map_find_value(global.attribute, "Miscast_Chance"), ds_map_find_value(global.attribute, "Miracle_Chance"), ds_map_find_value(global.attribute, "Miracle_Power"), ds_map_find_value(global.attribute, "Bonus_Range"));
scr_skill_atr(1);
filter = scr_water_full_collision_barrier_filter;
click_snd = 2357;
