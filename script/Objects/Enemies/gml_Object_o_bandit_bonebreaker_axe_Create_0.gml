event_inherited();
scr_param("Brigand Bonebreaker 2HAxe");
critDeathAnimationFraction = "";
netSize = "high";
scr_create_skill_map("Wide_Cut");
scr_create_skill_map("Dismember");
scr_create_skill_map("Reign_in_Blood");
scr_create_skill_map("Rampage");
scr_create_skill_map("Battering_Ram");
scr_create_skill_passive(6643);
scr_create_skill_passive(6646);
scr_create_skill_passive(6592);
scr_enemy_create_invisible_consum(6185, 50, irandom_range(1, 2));
scr_enemy_create_invisible_consum(6186, 25, irandom_range(1, 2));
scr_enemy_create_invisible_consum(6187, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 65);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 3, "2haxe"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 3, choose("Ring", "Amulet")), x, y, 15);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 15);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4462, 4461, 4464, 4443, 4311, 4122, 4120, 4126), x, y, 15);
    
    if (scr_chance_value(66, 1))
    {
        with (scr_loot(choose(4260), x, y, 100))
            scr_container_add_gold(50 + irandom(50));
    }
    
    scr_loot(choose(4416, 3880), x, y, 10);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(7959, 3271, 3364), x, y, 0.75 * ArmorDurability);
};
