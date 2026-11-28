event_inherited();
startcast_sprite_tag = "s_killingswingcast_";
skill = "Killing_Swing";
info = ds_list_find_value(global.skill_info_text, 17);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(107);
click_snd = 1828;
target_group = 3805;
main_spell = 5351;
