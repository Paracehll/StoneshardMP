scr_enemy_choose_sprite([7668, 7671]);
shadow_spr_shift = [0, 1];
event_inherited();
scr_param("Proselyte Chosen");
ds_list_add(cought_list, 1256, 1257, 1258, 1260);
scr_create_skill_map("Swipe");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_map("Series_of_Strikes");
scr_create_skill_map("Power_Kick");
scr_create_skill_passive(6591);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 13);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4330, 2286, 1292, 5730, 3243, 2636, 4326, 4325, 4327), x, y, 9);
};
