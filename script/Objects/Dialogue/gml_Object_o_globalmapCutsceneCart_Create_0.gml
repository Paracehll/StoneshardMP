event_inherited();
soundRoad = audio_play_sound(snd_caravan_moving_road, 4, true);
audio_sound_gain(soundRoad, 0, 0);
soundField = audio_play_sound(snd_caravan_moving_field, 4, true);
audio_sound_gain(soundField, 0, 0);
soundForest = audio_play_sound(snd_caravan_moving_forest, 4, true);
audio_sound_gain(soundForest, 0, 0);

with (guiParent)
{
    with (o_gui_button_map)
        actionKeyNoCheck = false;
    
    scr_escapeButtonListRemove(id);
    
    if (legendRender != -4)
    {
        instance_destroy(legendRender);
        legendRender = -4;
    }
    
    if (controlsRender != -4)
    {
        instance_destroy(controlsRender);
        controlsRender = -4;
    }
    
    if (togglePanelsButton != -4)
    {
        instance_destroy(togglePanelsButton);
        togglePanelsButton = -4;
    }
}

state = -1;
startGridX = -1;
startGridY = -1;
endGridX = -1;
endGridY = -1;
targetGridX = -1;
targetGridY = -1;
startAstarGridX = -1;
startAstarGridY = -1;
endAstarGridX = -1;
endAstarGridY = -1;
targetAstarGridX = -1;
targetAstarGridY = -1;
nextGridX = -1;
nextGridY = -1;
tilesCount = 0;
timestamp = scr_timeGetTimestamp();
pathDraw = true;
cartPath = -1;
markID = -4;
easingStartX = -1;
easingStartY = -1;
easingChangeX = -1;
easingChangeY = -1;
easingPercent = 0;
easingSpeed = 0;
easingTime = 0;
movementTime = 0;
movementSpeed = 0;
timeSecondsPassed = 0;
discoveredTilesArray = [];
