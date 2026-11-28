function scr_enemy_rewind_attack(arg0)
{
    if (state != "attack")
        exit;
    
    time_when_player_out_VSN += math_round(arg0);
    
    if (time_when_target_out_VSN >= 10)
        scr_stateIdle();
}
