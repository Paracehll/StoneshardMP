event_inherited();
id_name = "brew_vyn";
occupation = "worker";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
scr_create_skill_map("Onslaught");
scr_create_skill_map("Power_Kick");
Material_Spec = ["wood", "metal", "cloth", "leather"];
can_repair = true;
myfloor = "S1";
myfloor_counter = "S1";
scr_set_hl();
ai_script = scr_enemy_choose_state;
idle_state = false;
rumors = false;
chat = false;
name = ds_list_find_value(global.npc_constant_name, 49);

loot_script = function()
{
    var range = irandom_range(35, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "mace"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 5, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 4140, 4150, 4143, 4224, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685), x, y, 10);
    scr_loot(choose(4451, 4311, 4447, 4129, 4454, 4450, 4473, 4446), x, y, 5);
    
    if (scr_chance_value(15, 1))
        scr_money_out(1 + irandom(9), x, y);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
