event_inherited();
scr_param("Brigand Raubritter Flail");
is_noble = true;
scr_create_skill_map("Raise_Shield");
scr_create_skill_map("Ram");
scr_create_skill_map("Onslaught");
scr_create_skill_map("Armor_Break");
scr_create_skill_map("Knockout");
scr_create_skill_map("Unyielding_Defence");
scr_create_skill_map("Battering_Ram");
scr_create_skill_map("Thirst_for_Battle");
scr_create_skill_passive(595);
scr_create_skill_passive(6458);
scr_create_skill_passive(6463);
scr_create_skill_passive(6578);
scr_enemy_create_invisible_consum(6185, 100, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 75, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 25, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(4, 4, "mace"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    range = random_range(30, 60);
    
    if (scr_chance_value(75))
    {
        with (scr_weapon_loot(scr_find_weapon_params(4, 4, "shield"), x, y, 100))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        with (scr_weapon_loot("Heater Shield F", x, y, 100))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(4, 4, choose("Ring", "Amulet")), x, y, 15, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 15);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 15);
    
    with (scr_loot(choose(4260), x, y, 66))
        scr_container_add_gold(125 + irandom(125));
    
    scr_loot(choose(4374, 4385, 3880, 4398), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307, 3271, 3364), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
