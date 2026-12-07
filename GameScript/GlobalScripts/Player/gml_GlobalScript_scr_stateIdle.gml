function scr_stateIdle()
{
    state = "idle";
    time_when_target_out_VSN = 0;
    
    if (object_index == o_harpy && !is_flying)
        scr_enemy_toggle_flight(false);
}
