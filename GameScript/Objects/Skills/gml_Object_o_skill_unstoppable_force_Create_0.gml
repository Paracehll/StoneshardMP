event_inherited();
startcast_sprite_tag = "s_unstoppableforcecast_";
skill = "Unstoppable_Force";
info = ds_list_find_value(global.skill_info_text, 16);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "PRC"));
scr_skill_atr(25);
target_group = 3805;
main_spell = 5349;
click_snd = 1843;
