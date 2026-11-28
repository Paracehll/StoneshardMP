event_inherited();

with (markID)
{
    if (easingFinished)
    {
        other.easingPercent = 100;
        easingFinished = false;
        break;
    }
    
    if (easingState == -1)
    {
        easingState = 0;
        easingScaleSpriteIndexEnd = 9744;
        easingFinished = false;
        break;
    }
}

if (easingPercent == 100)
    scr_globalmapCutsceneCartStateUpdate(2);
