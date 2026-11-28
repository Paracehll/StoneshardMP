event_inherited();
skill = "Deflect";
info = ds_list_find_value(global.skill_info_text, 11);
ds_list_add(attribute, ds_map_find_value(global.attribute, "STR"), ds_map_find_value(global.attribute, "Mainhand_Efficiency"), ds_map_find_value(global.attribute, "Offhand_Efficiency"));
click_snd = 2088;
scr_skill_atr(33);
