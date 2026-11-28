scr_enemy_choose_sprite([13812, 15889]);
event_inherited();
scr_param("Proselyte Zealot Mace");
critDeathAnimationFraction = "Human";
scr_create_skill_map("Onslaught");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(6459);
scr_create_skill_passive(3612);

loot_script = function()
{
    var range = random_range(20, 60);
    
    with (scr_weapon_loot(choose("Peasant Flail", "Rebel Flail", "Militia Flail"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 6);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4460), x, y, 15);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 1292, 5730, 3617, 3243), x, y, 9);
};
