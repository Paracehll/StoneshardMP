switch (state)
{
    case 1:
        easingPercent = 0;
        alarm[0] = room_speed;
        break;
    
    case 2:
        easingPercent = 100;
        alarm[0] = room_speed / 2;
        break;
    
    case 3:
        easingPercent = 0;
        alarm[0] = room_speed;
        break;
    
    case 4:
        easingPercent = 0;
        alarm[0] = room_speed;
        break;
}
