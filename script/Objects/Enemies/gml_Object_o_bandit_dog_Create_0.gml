scr_enemy_choose_sprite([8199, 8201, 8206]);
event_inherited();
scr_param("Guard Dog");
scr_create_skill_map("Loud_Barking");
scr_create_skill_map("Grab_Em");
hide_type = "o_loot_hide_wardog01";
ds_list_add(loot_list_meat, "o_loot_sinewymeat", 1);
