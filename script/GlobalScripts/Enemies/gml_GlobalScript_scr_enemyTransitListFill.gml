function scr_enemyTransitListFill(arg0, arg1 = true)
{
    with (o_enemyTransitionsController)
    {
        transitionID = arg0;
        skipTurn = true;
        __dsDebuggerListClear(enemiesPointsList);
        
        if (arg1)
            event_user(0);
    }
}
