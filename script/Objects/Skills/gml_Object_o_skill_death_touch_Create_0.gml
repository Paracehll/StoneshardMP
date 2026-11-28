event_inherited();
skill = "Death_Touch";
scr_skill_atr();
can_learn = true;
ignore_interact = true;
startcast_sprite_tag = "s_deathtouch_";
ds_list_add(attribute, ds_map_find_value(global.attribute, "Magic_Power"));
