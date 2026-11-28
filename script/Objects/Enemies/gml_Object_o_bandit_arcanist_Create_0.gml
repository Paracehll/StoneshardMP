event_inherited();
scr_param("Brigand Arcanist");
scr_create_skill_map("Planar_Exchange");
scr_create_skill_map("Aether_Shield");
scr_create_skill_map("Mana_Crystal");
scr_create_skill_map("Astral_Phantasm");
scr_create_skill_map("Seal_of_Power");
scr_create_skill_map("Seal_of_Reflection");
scr_create_skill_map("Seal_of_Shackles");
scr_create_skill_map("Peacemaker");
scr_create_skill_passive(1244);
scr_create_skill_passive(2082);
scr_create_skill_passive(1415);
scr_create_skill_passive(3555);
scr_create_skill_passive(9234);
scr_enemy_create_invisible_consum(6185, 100, 2);
scr_enemy_create_invisible_consum(6186, 100, irandom_range(1, 2));
scr_enemy_create_invisible_consum(6187, 100, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(4, 4, "2hStaff"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(4, 4, "Ring"), x, y, 25);
    scr_weapon_loot(scr_find_weapon_params(4, 4, "Amulet"), x, y, 25);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 15);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4462, 4456, 4464, 4443, 4311, 4122, 4120, 4126), x, y, 15);
    
    if (scr_chance_value(66, 1))
    {
        with (scr_loot(choose(4260), x, y, 100))
            scr_container_add_gold(125 + irandom(125));
    }
    
    scr_loot(choose(2638, 3116), x, y, 33);
    scr_loot(scr_get_scroll(true), x, y, 25);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2864, 2066, 3364), x, y, 0.75 * ArmorDurability);
};
