switch (state)
{
    case 11:
        detectRadius = 52;
        pointPriorityChance = 100;
        sprite_index = s_rat_idle;
        image_index = 0;
        image_speed = 1;
        break;
    
    case 12:
        percent = -1;
        pointIndex = 0;
        pointPriorityChance = 95;
        pointIndexCount = irandom_range(5, 15);
        detectRadius = 52;
        dir = irandom(360);
        dirFov = 90;
        dirFovHalf = 45;
        spdMultiplier = 1;
        break;
    
    case 13:
        percent = -1;
        pointIndex = 0;
        pointIndexCount = 0;
        pointPriorityChance = 100;
        detectRadius = 78;
        dirFov = 90;
        dirFovHalf = 45;
        spdMultiplier = 2;
        break;
}
