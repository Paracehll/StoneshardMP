if (visible)
{
    if (!effectStarted)
    {
        image_alpha = scr_approach(image_alpha, 1, 0.05);
        
        if (image_alpha == 1)
        {
            effectStarted = true;
            effectFinished = false;
        }
    }
    else if (effectDestroy)
    {
        image_alpha = scr_approach(image_alpha, 0, 0.05);
        
        if (image_alpha == 0)
        {
            alarm[0] = 5;
            guiVisibility = false;
            scr_guiVisibleUpdate(id, false);
        }
    }
}
