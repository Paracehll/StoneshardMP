scr_enemy_choose_sprite([12987, 6740]);
event_inherited();
scr_param("Proselyte Impaler");
shadow_spr = 9849;
shadow_spr_shift = [0, -2];
netSize = "default";
netOffset = [-5, 0];
netWaterDeepOffset = [0, 0];
netWaterDeepDrawLimit = undefined;
scr_create_skill_map("Bloodletting");
scr_create_skill_map("Piercing_Lunge");
scr_create_skill_map("Sudden_Strike");
scr_create_skill_map("Dash");
scr_create_skill_map("Elusiveness");
scr_create_skill_map("Net_Throw");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(3612);
scr_create_skill_passive(6595);
scr_create_skill_passive(6587);

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "spear"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 13);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443), x, y, 13);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457), x, y, 13);
};
