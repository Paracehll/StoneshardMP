event_inherited();

if (alarm[0] == -1)
{
    if (state != statePrevious)
    {
        event_user(10);
        statePrevious = state;
    }
    
    if (state != -1)
        event_user(state);
}

depth = -y + 14;
