event_inherited();
startcast_sprite_tag = "s_cleavecast_";
skill = "Cleave";
info = ds_list_find_value(global.skill_info_text, 3);
main_spell = 5354;
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(79);
click_snd = 1984;
