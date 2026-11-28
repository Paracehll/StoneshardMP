if (easingFinished)
    exit;

switch (easingState)
{
    case 0:
        if (easingStatePercent == 100)
        {
            easingState = 1;
            easingStatePercent = 0;
        }
        else
        {
            if (easingFillingSound != -1 && !audio_is_playing(easingFillingSound))
                audio_play_sound(easingFillingSound, 4, true);
            
            easingStatePercent = scr_approach(easingStatePercent, 100, easingFillingPercentSpeed);
            easingFillingPercent = easingStatePercent / 100;
        }
        
        break;
    
    case 1:
        if (easingStatePercent == 100)
        {
            easingState = 2;
            easingStatePercent = 0;
            easingFillingPercent = 0;
            sprite_index = easingScaleSpriteIndexEnd;
            
            if (easingFillingSound != -1 && audio_is_playing(easingFillingSound))
                audio_stop_sound(easingFillingSound);
            
            if (easingScaleSound != -1)
                audio_play_sound(easingScaleSound, 4, false);
        }
        else
        {
            easingStatePercent = scr_approach(easingStatePercent, 100, easingScaleSpeed);
            image_xscale = 1 - (easeInBack(easingStatePercent / 100) * 0.5);
            image_yscale = image_xscale;
        }
        
        scr_guiSizeUpdate(id, sprite_width, sprite_height);
        break;
    
    case 2:
        if (easingStatePercent == 100)
        {
            easingState = -1;
            easingStatePercent = 0;
            easingFinished = true;
        }
        else
        {
            easingStatePercent = scr_approach(easingStatePercent, 100, easingScaleSpeed);
            image_xscale = 0.5 + (easeOutBack(easingStatePercent / 100) * 0.5);
            image_yscale = image_xscale;
        }
        
        scr_guiSizeUpdate(id, sprite_width, sprite_height);
        break;
}
