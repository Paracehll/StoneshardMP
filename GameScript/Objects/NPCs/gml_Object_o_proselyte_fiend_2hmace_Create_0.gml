scr_enemy_choose_sprite([3014, 14269]);
event_inherited();
scr_param("Proselyte Fiend 2HMace");
scr_create_skill_map("Mighty_Swing");
scr_create_skill_map("Unstoppable_Force");
scr_create_skill_map("Skull_Crusher");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(1890);
scr_create_skill_passive(2288);
scr_create_skill_passive(6632);

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "2hmace"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 9);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443), x, y, 9);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457), x, y, 13);
};
