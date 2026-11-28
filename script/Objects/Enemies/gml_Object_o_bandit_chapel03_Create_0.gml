event_inherited();
avatar = 12610;
scr_param("Brigand Marauder 2HAxe");
scr_create_skill_map("Wide_Cut");
scr_create_skill_map("Dismember");
scr_create_skill_map("Reign_in_Blood");
scr_create_skill_passive(6646);
scr_enemy_create_invisible_consum(6185, 40, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 20, choose(1, 2));

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(2, 2, "2haxe"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 4);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4118, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4311), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(20 + irandom(15), x, y);
    
    scr_loot(choose(4416), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 5353, 7959, 307), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
