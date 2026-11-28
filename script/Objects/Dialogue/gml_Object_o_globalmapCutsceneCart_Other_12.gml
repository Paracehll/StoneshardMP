if (targetAstarGridX != -1 && targetAstarGridY != -1)
{
    timeSecondsPassed += easingTime;
    easingPercent = scr_approach(easingPercent, 100, easingSpeed);
    var _ease = easingPercent / 100;
    scr_guiLayoutOffsetUpdate(markID, (easingStartX + (easingChangeX * _ease)) * global.glmapScale, (easingStartY + (easingChangeY * _ease)) * global.glmapScale);
}

if (easingPercent == 100)
{
    var _gridX = cartPath.getTileX(0);
    var _gridY = cartPath.getTileY(0);
    var _hasAmbush = false;
    
    if (targetGridX != _gridX || targetGridY != _gridY)
    {
        targetGridX = _gridX;
        targetGridY = _gridY;
        nextGridX = cartPath.getTileX(1);
        nextGridY = cartPath.getTileY(1);
        tilesCount++;
        event_user(10);
    }
    
    if (targetAstarGridX != -1 && targetAstarGridY != -1)
    {
        cartPath.deletePoint(0);
        event_user(11);
    }
    
    if (_hasAmbush)
    {
        scr_globalmapCutsceneCartStateUpdate(4);
    }
    else if (cartPath.getPointsCount() == 0)
    {
        audio_sound_gain(soundRoad, 0, 200);
        audio_sound_gain(soundField, 0, 200);
        audio_sound_gain(soundForest, 0, 200);
        audio_play_sound(snd_caravan_horses_stop, 4, false);
        scr_globalmapCutsceneCartStateUpdate(3);
    }
    else
    {
        if (audio_sound_get_gain(soundRoad) == 0)
            audio_sound_gain(soundRoad, 4, 200);
        
        switch (cartPath.getPointWeight(0))
        {
            case 1:
                audio_sound_gain(soundField, 0, 200);
                audio_sound_gain(soundForest, 0, 200);
                break;
            
            case 12:
                audio_sound_gain(soundField, 1, 200);
                audio_sound_gain(soundForest, 0, 200);
                break;
            
            case 24:
                audio_sound_gain(soundField, 1, 200);
                audio_sound_gain(soundForest, 1, 200);
                break;
        }
        
        if (targetAstarGridX == -1 && targetAstarGridY == -1)
            audio_play_sound(snd_caravan_horses_start, 4, false);
        
        var _astarWorldCell = 17.333333333333332;
        targetAstarGridX = cartPath.getPointX(0);
        targetAstarGridY = cartPath.getPointY(0);
        easingStartX = markID.guiLayoutOffsetLeft / global.glmapScale;
        easingStartY = markID.guiLayoutOffsetTop / global.glmapScale;
        easingChangeX = ((targetAstarGridX * _astarWorldCell) + (_astarWorldCell / 2)) - easingStartX;
        easingChangeY = ((targetAstarGridY * _astarWorldCell) + (_astarWorldCell / 2)) - easingStartY;
        movementTime = cartPath.getPointTime(0);
        movementSpeed = cartPath.getPointSpeed(0);
        easingSpeed = 100 / movementSpeed;
        easingTime = math_round((movementTime / movementSpeed) * 60);
        easingPercent = 0;
        __show_debug_message("EASING TIME: " + string(easingTime) + " | EASING SPEED: " + string(easingSpeed) + " | TIME: " + string(movementTime) + " | SPEED: " + string(movementSpeed));
    }
}
