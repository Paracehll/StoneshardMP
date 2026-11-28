scr_enemy_choose_sprite([2150, 12906]);
event_inherited();
scr_param("Proselyte Templar");
critDeathAnimationFraction = "";
shadow_spr_shift = [0, 2];
scr_create_skill_map("Oath_of_Protection");
scr_create_skill_map("Oath_of_Retribution");
scr_create_skill_map("Oath_of_Guidance");
scr_create_skill_map("Onslaught");
scr_create_skill_map("Armor_Break");
scr_create_skill_map("Battering_Ram");
scr_create_skill_map("Brace_For_Impact");
scr_create_skill_map("Vampiric_Blood");
scr_create_skill_passive(1059);
scr_create_skill_passive(6463);
scr_create_skill_passive(6523);

loot_script = function()
{
    var range = irandom_range(20, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 3, "mace"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, choose("Ring", "Amulet")), x, y, 9);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458, 4459, 4460, 4443, 4440), x, y, 6);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4310, 4330, 2286, 5730, 3617, 3243, 4326, 2636, 4325, 4327, 5118, 2426, 5449, 4457, 4348, 4338), x, y, 9);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 307, 3271), x, y, 0.75 * ArmorDurability);
};
