event_inherited();
skill = "Arc_Cleave";
info = ds_list_find_value(global.skill_info_text, 7);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "AGL"), ds_map_find_value(global.attribute, "PRC"), ds_map_find_value(global.attribute, "WIL"));
scr_skill_atr(124);
main_spell = 5357;
startcast_sprite_tag = "s_arccleavecast_";
click_snd = 1211;
