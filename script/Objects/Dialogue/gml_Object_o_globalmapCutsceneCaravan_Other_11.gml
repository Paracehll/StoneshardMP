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
        easingFillingSound = 2261;
        easingScaleSound = 2391;
        easingState = 0;
        easingScaleSpriteIndexEnd = 12726;
        easingFillingPercentSpeed = 100 / (scr_caravanSettingsGetDispatchTime(other.startGridX, other.startGridY) * 20);
        easingFinished = false;
        break;
    }
    
    if (easingState == 0)
    {
        var _dispatchTime = scr_caravanSettingsGetDispatchTime(other.startGridX, other.startGridY);
        var _dispatchTimeFrames = _dispatchTime * 20;
        var _dispatchTimeSeconds = _dispatchTime * 3600;
        other.timeSecondsPassed += (_dispatchTimeSeconds / _dispatchTimeFrames);
        break;
    }
}

if (easingPercent == 100)
    scr_globalmapCutsceneCartStateUpdate(2);
