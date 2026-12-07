if (!scr_unitTurnGetTime())
{
    scr_unitInterractImpact();
    
    if (!is_lock)
    {
        event_user(3);
    }
    else
    {
        event_user(4);
        scr_allturn();
    }
}
