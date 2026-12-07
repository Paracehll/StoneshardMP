event_inherited();
on_tavern = true;
town = "RottenWillow";
town_faction = "RottenWillow";
id_name = "willow_enchanter";
occupation = "lowcrey";
show_faction = false;
name = ds_list_find_value(global.npc_constant_name, 53);
chat = false;
rumors = false;
scr_create_skill_map("Fire_Barrage");
scr_create_skill_map("Incineration");
scr_create_skill_map("Discharge");
scr_create_skill_map("Chain_Lightning");
scr_create_skill_map("Curse");
scr_create_skill_map("Life_Leech");
scr_create_skill_map("Seal_of_Shackles");
scr_create_skill_map("Seal_of_Reflection");
scr_create_skill_map("Aether_Shield");
scr_create_skill_map("Mana_Crystal");
scr_create_skill_map("Astral_Phantasm");
scr_create_skill_passive(1415);
scr_create_skill_passive(9234);
scr_buying_loot_category("armor", "weapon", "jewelry", "scroll");
scr_npc_gold_init(1000, 2000);
Buying_Quality = UnknownEnum.Value_5;
Selling_Prices = 1.2;
is_buys_curse_item = true;
can_trade_array = [1, 1, 1, 1];
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
myfloor = "H1";
myfloor_counter = "H1";
scr_set_hl();
time_period_night = do_animation;
ai_script = scr_enemy_choose_state;
idle_state = false;
place = "tavern";
dialog_id = "willow_lowcrey";
can_start_quest_dialogue = false;

if (scr_dialogue_complete("lowcreyGreeting"))
    can_start_quest_dialogue = true;

quest_manticore_enchanter_wait_target = 139815;

enum UnknownEnum
{
    Value_5 = 5
}
