scr_enemy_choose_sprite([15738, 10803]);
event_inherited();
scr_param("Proselyte Cherub Spear");
critDeathAnimationFraction = "Proselyte";
isIdleAnimation = true;
image_speed = 1;
fly_buff = 1502;
scr_create_skill_map("Judgement_Day");
scr_create_skill_map("Cull_the_Weak");
scr_create_skill_map("Rapid_Flight");
scr_create_skill_map("Nail_Down");
scr_create_skill_map("Piercing_Lunge");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(5553);
scr_create_skill_passive(1890);
scr_create_skill_passive(2288);
scr_create_skill_passive(6619);
scr_create_skill_passive(494);

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "2haxe"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, choose("Ring", "Amulet")), x, y, 9);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443, 4440), x, y, 6);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457, 4348, 4338), x, y, 13);
};
