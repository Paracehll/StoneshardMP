function scr_stateAllyAttack()
{
    scr_stateAttack();
    
    if (instance_exists(fsm_ally_attacker))
        time_when_player_out_VSN = fsm_ally_attacker.time_when_player_out_VSN;
}
