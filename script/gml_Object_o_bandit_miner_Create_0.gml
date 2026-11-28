scr_enemy_choose_sprite([13148, 8056, 12865]);
event_inherited();
scr_param("Brigand Miner");

loot_script = function()
{
    var range = random_range(25, 75);
    
    with (scr_weapon_loot("Pickaxe", x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 2, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4311), x, y, 5);
    
    repeat (irandom_range(1, 2))
        scr_loot(choose(3033, 4910), x, y, 15);
    
    scr_loot(264, x, y, 2);
    
    if (scr_chance_value(10, 1))
        scr_money_out(1 + irandom(5), x, y);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
