event_inherited();
npc_target = instance_create_depth(scr_round_cell(xstart), scr_round_cell(ystart), 0, o_NPC_target);
target_array = [npc_target, npc_target, npc_target, npc_target];
time_period_night = do_animation;
rumors = false;
scr_npc_gold_init(3, 6);
