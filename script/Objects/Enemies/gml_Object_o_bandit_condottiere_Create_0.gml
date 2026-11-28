event_inherited();
scr_param("Brigand Condottiere");
is_noble = true;
scr_create_skill_map("Advance");
scr_create_skill_map("Cleave");
scr_create_skill_map("Ram");
scr_create_skill_map("Defensive_Stance");
scr_create_skill_map("Brace_For_Impact");
scr_create_skill_map("Raise_Shield");
scr_create_skill_passive(6520);
scr_create_skill_passive(6523);
scr_create_skill_passive(6436);
scr_create_skill_passive(6573);
scr_enemy_create_invisible_consum(6185, 80, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6187, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(3, 4, "sword"), x, y, 100))
        scr_inv_atr_set("Duration", range);
    
    range = random_range(30, 60);
    
    if (scr_chance_value(95))
    {
        with (scr_weapon_loot(scr_find_weapon_params(3, 4, "shield"), x, y, 100))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        with (scr_weapon_loot("Crow Heater Shield", x, y, 100, UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(3, 4, choose("Ring", "Amulet")), x, y, 10);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4138, 2766, 4133, 7651, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218, 1008), x, y, 15);
    scr_loot(choose(4451, 4447, 4450, 4311, 4129, 4122, 4118, 4126, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4443), x, y, 15);
    
    with (scr_loot(choose(4260), x, y, 66))
        scr_container_add_gold(75 + irandom(75));
    
    scr_loot(choose(4363, 4385), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(307, 3271, 3364, 3694), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_6 = 6
}
