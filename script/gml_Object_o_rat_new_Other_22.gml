if (percent == -1)
{
    if (scr_ratDangerCheck(detectRadius))
    {
        state = 13;
        exit;
    }
    
    if (pointIndex >= pointIndexCount)
    {
        if (scr_chance_value(50))
        {
            state = 11;
            exit;
        }
    }
    
    var _dir = angle_normalize(dir);
    dir = irandom_range(_dir - dirFovHalf, _dir + dirFovHalf);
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
