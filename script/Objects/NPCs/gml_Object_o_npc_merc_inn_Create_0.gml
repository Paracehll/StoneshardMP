event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "T1", "T1", "T1", "T1");
time_period_night = time_period_evening;
myfloor = "T1";
myfloor_counter = "T1";
occupation = "merc_SI";
avatar = 5851;
ai_script = scr_enemy_choose_state;

loot_script = function()
{
    if (!scr_dialogue_complete("mercPrisonrReward"))
        scr_loot(3418, x, y, 100);
};

scr_buying_loot_category("alcohol", "beverage", "medicine", "food", "jewelry", "valuable");
scr_npc_gold_init(274);
chat = false;
scr_create_skill_map("Cleave");
scr_create_skill_map("Advance");
scr_create_skill_map("Fencer_Stance");
scr_create_skill_map("Power_Kick");
scr_create_skill_map("Dash");
scr_create_skill_map("Seize_the_Initiative");
dialog_id = "bynn_merc_prison";
name = ds_list_find_value(global.npc_constant_name, 111);
