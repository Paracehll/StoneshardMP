function scr_stateFleeAbs(arg0 = false)
{
    is_absolute_state_transition = true;
    absolute_state_transition = scr_stateFlee;
    
    if (arg0)
        script_execute(scr_enemy_choose_state_new);
}
