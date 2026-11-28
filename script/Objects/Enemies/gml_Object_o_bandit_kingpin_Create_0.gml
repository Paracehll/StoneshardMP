event_inherited();
scr_param("Brigand Kingpin");
netSize = "high";
critDeathAnimationFraction = "";
shadow_spr_shift = [2, 0];
scr_create_skill_map("Onslaught");
scr_create_skill_map("Armor_Break");
scr_create_skill_map("Power_Kick");
scr_enemy_create_invisible_consum(6185, 15, 1);

loot_script = function()
{
    var range = irandom_range(30, 60);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, choose("mace", "2hmace")), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 2, choose("Ring", "Amulet")), x, y, 10, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 8701, 4143, 7354, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685, 4224, 4218), x, y, 5);
    scr_loot(choose(4451, 4447, 4450, 4129, 4454, 4446, 3098, 4452, 4311), x, y, 15);
    
    with (scr_loot(choose(4260), x, y, 66))
        scr_container_add_gold(20 + irandom(20));
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
