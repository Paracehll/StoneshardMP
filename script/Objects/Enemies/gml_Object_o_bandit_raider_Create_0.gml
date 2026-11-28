event_inherited();
scr_param("Brigand Raider");
netSize = "high";
critDeathAnimationFraction = "";
shadow_spr_shift = [2, 0];
scr_create_skill_map("Crippling_Lunge");
scr_create_skill_map("Cut_Through");
scr_create_skill_map("Ram");
scr_create_skill_map("Raise_Shield");
scr_create_skill_passive(6520);
scr_create_skill_passive(6449);
scr_enemy_create_invisible_consum(6185, 25, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 25, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "axe"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "shield"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 20);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4311, 4464, 4462, 4445, 4463), x, y, 33);
    scr_loot(264, x, y, 15);
    
    if (scr_chance_value(100, 1))
    {
        with (scr_loot(choose(4260), x, y, 100))
            scr_container_add_gold(50 + irandom(50));
    }
    
    scr_loot(choose(4364), x, y, 5);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443, 2864, 5353), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
