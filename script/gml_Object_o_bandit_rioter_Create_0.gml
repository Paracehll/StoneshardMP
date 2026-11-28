scr_enemy_choose_sprite([7904, 7907, 7912]);
event_inherited();
scr_param("Brigand Rioter");
scr_create_skill_map("Piercing_Lunge");

loot_script = function()
{
    if (sprite_index == s_bandit_rioter01 || sprite_index == s_bandit_rioter02)
    {
        var range = random_range(25, 55);
        
        with (scr_weapon_loot(choose("Peasant Pitchfork"), x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        var range = random_range(25, 55);
        
        with (scr_weapon_loot(choose("Godentag"), x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 2, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4311), x, y, 5);
    
    if (scr_chance_value(10, 1))
        scr_money_out(1 + irandom(5), x, y);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
