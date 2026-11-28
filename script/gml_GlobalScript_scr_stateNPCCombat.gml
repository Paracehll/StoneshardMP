function scr_stateNPCCombat()
{
    state = "npc combat";
    time_when_target_out_VSN = 0;
    threat_time = 0;
    is_threated_at_player = false;
    
    if (object_index == o_harpy && !is_flying)
        scr_enemy_toggle_flight(true);
}
