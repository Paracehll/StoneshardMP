event_inherited();
scr_param("Undertaker Roadside Chapel");
id_name = "roadsidecemetery_undertaker";
name = ds_list_find_value(global.npc_constant_name, 148);
occupation = "undertaker_RC";
show_faction = false;
show_town = false;
scr_buying_loot_category("alcohol", "medicine", "beverage", "food", "tool");
scr_npc_gold_init(200, 500);
Equipment_Tier_Min = 2;

if (scr_atr("LVL") < 20)
    Equipment_Tier_Max_Base = 4;
else
    Equipment_Tier_Max_Base = 5;

Durability_Range_Min = 40;
Durability_Range_Max = 80;
Durability_Threshold = 25;

__update_trades_availability = function()
{
    can_trade_array = [1, 1, 1, 0];
    
    if (scr_dialogue_complete("blackTabletFinal00"))
        Selling_Prices = 2.5;
    else
        Selling_Prices = 0.5;
    
    if (!scr_dialogue_complete("blackTabletIntroDigger00"))
        can_trade_array = [0, 0, 0, 0];
};

__update_trades_availability();
Buying_Prices -= 0.1;
Junk_BP += 0.7;
Valuable_BP += 0.1;
Equipment_Uncommon_Chance = 66;
Equipment_Rare_Chance = 50;
trade_tags = "aldor elven nistra fjall magic common uncommon rare";
scr_create_skill_map("Mighty_Swing");
scr_create_skill_map("Power_Kick");
scr_create_skill_map("Sweep");
scr_create_skill_map("Sudden_Strike");
scr_create_skill_map("Against_the_Odds");
scr_create_skill_map("Elusiveness");
scr_create_skill_passive(6594);
scr_create_skill_passive(6573);
scr_create_skill_passive(6590);
scr_enemy_create_invisible_consum(6185, 100, 2);
scr_enemy_create_invisible_consum(6186, 100, 1);
scr_enemy_create_invisible_consum(6187, 100, 1);

loot_script = function()
{
    scr_loot(3243, x, y, 100);
    scr_loot(4481, x, y, 100);
    scr_loot(1774, x, y, 100);
    
    if (instance_exists(o_pass_skill_self_repair) && o_pass_skill_self_repair.is_open)
        scr_loot(choose(3443, 5353, 2934, 3694, 7959, 307), x, y, 0.75 * ArmorDurability);
};

can_trade_array = [1, 1, 1, 0];
chat = false;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "T1", "T1");
myfloor = "S1";
myfloor_counter = "S1";
dialog_id = "crossroad_chapel_gravedigger";
ai_script = scr_enemy_choose_state;
retreat_voice_tag = "";
voice_tag_crimeAlarm = "";

__update_ritual_target_sprite = function()
{
    with (o_npc_target_black_tablet_ritual_undertaker)
    {
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_FirstWave") >= 0)
        {
            if (scr_npc_lines_black_tablet_is_ritual_failed() || scr_npc_lines_black_tablet_is_ritual_complete())
                npc_sprite = -4;
            else if (scr_quest_get_progress("BlackTablet", "BlackTablet_ThirdWave"))
                npc_sprite = 15043;
            else
                npc_sprite = 9495;
        }
    }
};

attack_tolerance = 3;
