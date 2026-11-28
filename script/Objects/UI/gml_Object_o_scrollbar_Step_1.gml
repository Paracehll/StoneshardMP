if (guiVisible)
{
    position += spd;
    spd = lerp(spd, 0, 0.25);
    
    if (position < 0)
    {
        position = 0;
        spd = 0;
    }
    else if (position > positionEnd)
    {
        position = positionEnd;
        spd = 0;
    }
    
    event_user(1);
}
