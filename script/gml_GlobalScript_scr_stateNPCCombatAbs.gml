function scr_stateNPCCombatAbs(arg0 = false)
{
    is_absolute_state_transition = true;
    absolute_state_transition = scr_stateNPCCombat;
    
    if (arg0)
        script_execute(scr_enemy_choose_state_new);
}
