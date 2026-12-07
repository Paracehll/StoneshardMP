scr_enemy_choose_sprite([7649, 7653, 7655, 5560, 16958]);
event_inherited();
scr_param("Proselyte Adept Dagger");
critDeathAnimationFraction = "Human";
scr_create_skill_map("Double_Jab");
scr_create_skill_map("Sacrificial_blood");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");

loot_script = function()
{
    var range = irandom_range(25, 55);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "dagger"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 6);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 9);
    scr_loot(4439, x, y, 6);
    scr_loot(scr_get_scroll(true), x, y, 6);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 1292, 5730, 3617, 3243), x, y, 9);
    
    if (scr_chance_value(13, 1))
        scr_money_out(1 + irandom(13), x, y);
};
