if (percent == -1)
{
    if (pointIndex >= pointIndexCount)
    {
        if (!scr_ratDangerCheck(detectRadius))
        {
            state = choose(11, 12);
            exit;
        }
        
        dir = scr_ratDangerGetDirection(detectRadius);
        pointIndex = 0;
        pointIndexCount = irandom_range(1, 5);
    }
    
    event_user(1);
    
    if (distance == 0)
    {
        state = 11;
        exit;
    }
    
    event_user(2);
    image_speed = 1;
    percent = 0;
}

event_user(3);

if (percent == 100)
{
    percent = -1;
    pointIndex++;
}
