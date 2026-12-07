function scr_stateExitFromRewind(arg0)
{
    if (state == "entrance_rewind")
    {
        scr_enemy_rewind_healing(arg0);
        state = state_store;
        scr_enemy_rewind_attack(arg0);
    }
}
