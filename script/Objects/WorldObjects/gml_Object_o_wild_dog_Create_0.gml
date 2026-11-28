scr_enemy_choose_sprite([9368, 14882, 6341]);
event_inherited();
scr_param("Wild Dog");
scr_create_skill_map("Loud_Barking");
scr_create_skill_map("Grab_Em");
scr_create_skill_passive(3474);
hide_type = "o_loot_hide_wilddog01";
ds_list_add(loot_list_meat, "o_loot_sinewymeat", 1);

if (scr_chance_value(50))
    Rotten_Meat_Scale = 0;
