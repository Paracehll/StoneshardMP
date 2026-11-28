if (!audio_is_playing(global.phaseSound))
{
    global.phaseSound = audio_play_sound(snd_amb_light_rain_loop, 4, 1);
    audio_sound_gain(global.phaseSound, 0, 0);
    
    if (ds_map_find_value(global.weatherDataMap, "thunderstrom"))
        event_perform(ev_alarm, 0);
}

audio_sound_gain(global.phaseSound, gain, 0);

with (o_shader_start)
    saturationRain = -(other.saturationMax * other.gain);
