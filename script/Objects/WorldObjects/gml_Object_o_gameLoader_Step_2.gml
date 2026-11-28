if (alarm[0] == -1)
{
    if (!isDataReady)
    {
        if (dataLoader == -4)
        {
            timerPart = get_timer();
            dataLoader = instance_create_depth(-50, -50, 0, o_dataLoader);
            dataLoader.alarm[0] = alarmDelayLoaderStart;
        }
        
        if (!instance_exists(dataLoader))
        {
            isDataReady = true;
            alarm[0] = alarmDelayLoaderFinish;
            __show_debug_message("[GAME LOADER] DATA LOADER TIME ELAPSED: " + string(get_timer() - timerPart));
            timerPart = -1;
        }
    }
    else if (!isSoundReady)
    {
        if (soundLoader == -4)
        {
            timerPart = get_timer();
            soundLoader = instance_create_depth(-50, -50, 0, o_soundLoader);
            soundLoader.alarm[0] = alarmDelayLoaderStart;
        }
        
        if (!instance_exists(soundLoader))
        {
            isSoundReady = true;
            alarm[0] = alarmDelayLoaderFinish;
            __show_debug_message("[GAME LOADER] SOUNDS LOADER TIME ELAPSED: " + string(get_timer() - timerPart));
            timerPart = -1;
        }
    }
    else if (!isTextReady)
    {
        if (textLoader == -4)
        {
            timerPart = get_timer();
            textLoader = instance_create_depth(-50, -50, 0, o_textLoader);
            textLoader.alarm[0] = alarmDelayLoaderStart;
        }
        
        if (!instance_exists(textLoader))
        {
            isTextReady = true;
            alarm[0] = alarmDelayLoaderFinish;
            __show_debug_message("[GAME LOADER] TEXT LOADER TIME ELAPSED: " + string(get_timer() - timerPart));
            timerPart = -1;
        }
    }
    else
    {
        instance_destroy();
    }
}
