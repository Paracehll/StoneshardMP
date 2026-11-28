scr_enemy_choose_sprite([2135, 17239]);
shadow_spr_shift = [0, 1];
event_inherited();
scr_param("Proselyte Executioner 2HSword");
scr_create_skill_map("Symphony_of_Pain");
scr_create_skill_map("Feint_Swing");
scr_create_skill_map("Bloodletting");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(168);
scr_create_skill_passive(4208);
scr_create_skill_passive(6512);

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "2hsword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 9);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443), x, y, 15);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 1292, 5730, 3617, 3243, 4326, 2636, 4325, 4327), x, y, 9);
};
