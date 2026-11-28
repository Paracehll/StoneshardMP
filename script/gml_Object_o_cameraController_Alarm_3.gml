if (resetRepeat)
{
    event_user(15);
}
else
{
    scr_cursorDataUpdate(displayMode);
    
    with (o_windowModeName)
        alarm[0] = room_speed;
    
    reset = false;
}
