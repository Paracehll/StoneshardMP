scr_enemy_choose_sprite([8050, 8053]);
event_inherited();
scr_param("Brigand Thug Spear");
scr_create_skill_map("Piercing_Lunge");
scr_create_skill_map("Nail_Down");
scr_create_skill_passive(6624);
scr_enemy_create_invisible_consum(6185, 20, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "spear"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4311), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(15 + irandom(10), x, y);
    
    scr_loot(choose(4412), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443, 2864, 5353), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
