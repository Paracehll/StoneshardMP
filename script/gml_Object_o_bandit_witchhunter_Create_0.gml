event_inherited();
scr_param("Brigand Witch Hunter");
scr_create_skill_map("Double_Jab");
scr_create_skill_map("Deadly_Trick");
scr_create_skill_map("Coup_de_Grace");
scr_create_skill_map("Dash");
scr_create_skill_map("Seal_of_Shackles");
scr_create_skill_map("Elusiveness");
scr_create_skill_map("Throw_Dagger");
scr_create_skill_map("Net_Throw");
scr_create_skill_passive(1415);
scr_create_skill_passive(6594);
scr_create_skill_passive(6587);
scr_create_skill_passive(6473);
scr_create_skill_passive(6591);
scr_create_skill_passive(6476);
scr_enemy_create_invisible_consum(6185, 100, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 75, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 25, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(4, 4, "dagger"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(4, 4, choose("Amulet")), x, y, 20);
    scr_weapon_loot(scr_find_weapon_params(4, 4, choose("Ring")), x, y, 20);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 15);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 15);
    
    with (scr_loot(choose(4260), x, y, 66))
        scr_container_add_gold(125 + irandom(125));
    
    scr_loot(choose(4378, 3116, 4402, 3880), x, y, 5);
    scr_loot(scr_get_scroll(true), x, y, 33);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3271, 3364, 2934, 3694, 1874), x, y, 0.75 * ArmorDurability);
};
