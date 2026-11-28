if (!instance_exists(parent) || !instance_exists(owner))
{
    instance_destroy();
    exit;
}

if (alarm[0] == -1)
{
    if (contentRecreate)
    {
        with (contentRender)
        {
            owner = other.owner;
            event_user(0);
        }
        
        overflowWidth = 999999;
        overflowHeight = 999999;
        contentRecreate = false;
    }
    
    scr_hoverUpdate(id, placementsArray);
    
    if (alarm[1] == -1 && overflowWidth != 0)
    {
        overflowWidthOffset = scr_approach(overflowWidthOffset, overflowWidthOffsetMax, 0.25);
        
        if (overflowWidthOffset == overflowWidthOffsetMax)
        {
            overflowWidthOffsetMax = (overflowWidthOffsetMax == 0) ? overflowWidth : 0;
            alarm[1] = room_speed;
        }
        
        surfaceRedraw = true;
    }
    
    if (alarm[2] == -1 && overflowHeight != 0)
    {
        overflowHeightOffset = scr_approach(overflowHeightOffset, overflowHeightOffsetMax, 0.25);
        
        if (overflowHeightOffset == overflowHeightOffsetMax)
        {
            overflowHeightOffsetMax = (overflowHeightOffsetMax == 0) ? overflowHeight : 0;
            alarm[2] = room_speed;
        }
        
        surfaceRedraw = true;
    }
    
    if (destroy)
    {
        image_alpha = scr_approach(image_alpha, 0, 0.2);
        
        if (image_alpha == 0)
            instance_destroy();
    }
    else
    {
        image_alpha = scr_approach(image_alpha, 1, 0.2);
    }
}
