if (easingFinished)
    exit;

switch (easingState)
{
    case 0:
        easingStatePercent = scr_approach(easingStatePercent, 100, easingScaleSpeed);
        image_xscale = 1 - (easeInBack(easingStatePercent / 100) * 0.5);
        image_yscale = image_xscale;
        
        if (easingStatePercent == 100)
        {
            easingState = 1;
            easingStatePercent = 0;
            sprite_index = easingScaleSpriteIndexEnd;
        }
        
        scr_guiSizeUpdate(id, sprite_width, sprite_height);
        break;
    
    case 1:
        easingStatePercent = scr_approach(easingStatePercent, 100, easingScaleSpeed);
        image_xscale = 0.5 + (easeOutBack(easingStatePercent / 100) * 0.5);
        image_yscale = image_xscale;
        
        if (easingStatePercent == 100)
        {
            easingState = -1;
            easingStatePercent = 0;
            easingFinished = true;
        }
        
        scr_guiSizeUpdate(id, sprite_width, sprite_height);
        break;
}
