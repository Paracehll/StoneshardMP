event_inherited();
scr_param("Brigand Torturer");
netSize = "high";
critDeathAnimationFraction = "";
shadow_spr_shift = [2, 0];
scr_create_skill_map("Mighty_Swing");
scr_create_skill_map("Unstoppable_Force");
scr_create_skill_map("Skull_Crusher");
scr_create_skill_map("Mayhem");
scr_create_skill_map("Power_Kick");
scr_create_skill_passive(6632);
scr_create_skill_passive(6635);
scr_create_skill_passive(6596);
scr_create_skill_passive(6194);
scr_enemy_create_invisible_consum(6185, 50, irandom_range(1, 2));
scr_enemy_create_invisible_consum(6186, 25, irandom_range(1, 2));
scr_enemy_create_invisible_consum(6187, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(choose("Woodsman Heavy Flail", "Long Flail"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 25);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 15);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4462, 4461, 4464, 4443, 4311, 4122, 4120, 4126), x, y, 5);
    scr_loot(choose(4451, 4447, 4458, 4454, 4446, 3098, 4452, 11, 4475, 4460, 4480), x, y, 100);
    
    if (scr_chance_value(100, 1))
    {
        with (scr_loot(choose(4260), x, y, 100))
            scr_container_add_gold(50 + irandom(50));
    }
    
    scr_loot(264, x, y, 20);
    scr_loot(choose(4420), x, y, 10);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 3271, 3364), x, y, 0.75 * ArmorDurability);
};
