event_inherited();
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
myfloor_counter = "S1";
myfloor = "S1";
occupation = "intendant";
can_trade_array = [0, 0, 0, 0];
trade_tags = "aldor common";
chat = false;
show_faction = false;
ai_script = scr_enemy_choose_state;
time_period_night = do_animation;
dialog_id = "leif_intro";
name = ds_list_find_value(global.npc_constant_name, 118);
scr_create_skill_map("Cut_Through");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Against_the_Odds");
scr_create_skill_map("Power_Kick");
is_water_ignore = true;

postTakeDamage = function(arg0)
{
    if (is_player(arg0) && !scr_dialogue_complete("leifQuarrelSverk00"))
    {
        scr_npc_transition_to_enemy(false);
        scr_stateAttackAbs(true);
        scr_npc_lines_verren_caravan_hiring_leif_start_fight();
    }
};

attack_tolerance = 0;
