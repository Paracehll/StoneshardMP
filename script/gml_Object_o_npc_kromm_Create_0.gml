event_inherited();
id_name = "brew_kromm";
occupation = "brewer";
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "H1", "H1", "H1", "H2");
scr_create_skill_map("Cut_Through");
scr_create_skill_map("Power_Kick");
scr_buying_loot_category("jewelry", "valuable", "comm_wheat", "comm_timber");
scr_buying_loot_object(776, 2949);
scr_npc_gold_init(250, 750);
Restock_Time = 168;
Price_Fluctuations = false;
Ale_SP_Mod -= 2.5;
Commodity_SP_Mod = 2.5;
Timber_BP = 1.15;
Wheat_BP = 1.05;
myfloor = "H1";
scr_set_hl();
ai_script = scr_enemy_choose_state;
idle_state = false;
name = ds_list_find_value(global.npc_constant_name, 48);
dialog_id = "osbrook_brewery_kromm";
can_trade_array = [0, 0, 0, 0];
rumors = true;
dialog_id = "osbrook_brewery_kromm";

loot_script = function()
{
    var range = irandom_range(35, 75);
    
    with (scr_weapon_loot(scr_find_weapon_params(1, 1, "axe"), x, y, 100, UnknownEnum.Value_1))
        scr_inv_atr_set("Duration", range);
    
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 5, UnknownEnum.Value_1);
    scr_loot(choose(4162, 4167, 4172, 4188, 4175, 4179, 4190, 3061, 4144, 4140, 4150, 4143, 4224, 4220, 4222, 4240, 4243, 4250, 4246, 1477, 1685), x, y, 10);
    scr_loot(choose(4451, 4311, 4447, 4129, 4454, 4450, 4473, 4446), x, y, 5);
    
    with (scr_loot(choose(4260), x, y, 100))
        scr_container_add_gold(25 + irandom(50));
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(2320, 3443), x, y, 0.75 * ArmorDurability);
};

enum UnknownEnum
{
    Value_1 = 1
}
