event_inherited();
startcast_sprite_tag = "s_warcrycast_";
skill = "War_Cry";
target_group = 3805;
ignore_interact = true;
visible_check = false;
scr_skill_atr(79);
click_snd = 2076;
ds_list_add(attribute, ds_map_find_value(global.attribute, "WIL"));
