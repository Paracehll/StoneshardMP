event_inherited();
scr_param("Brigand Overseer");
scr_create_skill_map("Lash_Blessing");
scr_create_skill_map("Power_Kick");
scr_create_skill_map("Sudden_Strike");
scr_enemy_create_invisible_consum(6185, 15, 1);

loot_script = function()
{
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 25);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4311), x, y, 15);
    
    repeat (irandom_range(3, 6))
        scr_loot(choose(4329, 4321, 3033, 4910), x, y, 100);
    
    scr_loot(264, x, y, 10);
    
    with (scr_loot(choose(4260), x, y, 100))
        scr_container_add_gold(20 + irandom(20));
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443), x, y, 0.75 * ArmorDurability);
};
