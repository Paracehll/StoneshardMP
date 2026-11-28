if (instance_exists(o_black_overlay) || instance_exists(previousSign))
    alarm[0] = room_speed / 2;

if (alarm[0] == -1)
{
    image_alpha = easeInOutQuint(easeTime, easeBegin, easeChange, easeDuration);
    
    if (easeTime == easeDuration)
    {
        if (maxAlpha)
        {
            alarm[0] = alarmDelay;
            easeTime = 0;
            easeBegin = 1;
            easeChange = -1;
            maxAlpha = 0;
        }
        else
        {
            instance_destroy();
        }
    }
    else
    {
        easeTime++;
    }
    
    if (!audioPlayed)
    {
        audio_play_sound(sound, 3, 0);
        audioPlayed = true;
    }
}
