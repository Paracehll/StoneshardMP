scr_enemy_choose_sprite([8462, 13204, 15138]);
event_inherited();
scr_onUnitEffectCreate(id, 843, -58);
scr_param("Brigand Prospector");
is_unit_lighting = true;
scr_create_skill_map("Mighty_Swing");
scr_create_skill_map("Power_Kick");
scr_create_skill_map("Dash");
scr_create_skill_passive(6592);
scr_create_skill_passive(6573);
scr_enemy_create_invisible_consum(6185, 30, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 30, choose(1, 2));

loot_script = function()
{
    var range = random_range(25, 75);
    
    with (scr_weapon_loot("Pickaxe", x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(2, 2, choose("Ring", "Amulet")), x, y, 2, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4150, 3359, 4140, 3279, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4118, 4454, 4446, 3098, 4452, 4445, 4458, 4460, 4441, 4444, 4311), x, y, 5);
    
    repeat (irandom_range(1, 2))
        scr_loot(choose(3033, 4321, 4329), x, y, 20);
    
    scr_loot(choose(507, 2317, 4299, 4295), x, y, 5);
    scr_loot(264, x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(20 + irandom(15), x, y);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 5353, 7959, 307), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
