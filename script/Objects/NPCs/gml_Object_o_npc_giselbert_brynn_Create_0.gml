event_inherited();
id_name = "brynnhunt_merchant";
name = ds_list_find_value(global.npc_constant_name, 127);
occupation = "merchant";
__dsDebuggerListClear(myfloor_list);

if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul") > 0)
    ds_list_add(myfloor_list, "H1", "H1", "H1", "H2");
else
    ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");

can_trade_array = [1, 1, 1, 0];
scr_buying_loot_category("alcohol", "jewelry", "valuable", "tool", "material");
scr_npc_gold_init(500, 1500);
Selling_Prices = 1.25;
Metal_BP_Mod += 0.1;
chat = true;
time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;

postTakeDamage = function(arg0)
{
    if (!is_player(arg0))
        exit;
    
    scr_quest_discard("BrynnBoarHunt", true);
    scr_npc_lines_brynn_hunt_trapdoor_check();
};
