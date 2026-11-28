scr_enemy_choose_sprite([7960, 7966, 7972]);
event_inherited();
scr_param("Brigand Outlaw");
ammoCount = irandom_range(8, 10);
scr_enemy_range_define();
reload = true;
scr_create_skill_map("Taking_Aim", UnknownEnum.Value_1);
scr_create_skill_map("Long_Range_Shot", UnknownEnum.Value_1);
scr_create_skill_passive(6496, UnknownEnum.Value_1);
scr_create_skill_map("Double_Jab", UnknownEnum.Value_2);
scr_enemy_create_invisible_consum(6185, 20, choose(1, 2));
scr_enemy_create_invisible_consum(6186, 10, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 2, "bow"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    if (sprite_index == s_bandit_outlaw01)
    {
        range = random_range(35, 75);
        
        with (scr_weapon_loot(choose("Reinforced Club"), x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        range = random_range(35, 75);
        
        with (scr_weapon_loot(choose("Brigand Dagger"), x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
    }
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4276, 4285, 4279, 4274, 4275, 4278, 4284, 4501, 4480, 4475, 4478, 4477, 4107), x, y, 4);
    
    if (scr_chance_value(15, 1))
        scr_money_out(15 + irandom(10), x, y);
    
    scr_loot(choose(4392), x, y, 2);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443, 2864, 5353), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
