if (!audio_is_playing(global.peakSound))
{
    global.peakSound = audio_play_sound(snd_amb_weather_rain_st_loop, 4, 1);
    audio_sound_gain(global.peakSound, 0, 0);
    global.windSound = audio_play_sound(snd_amb_weather_strong_wind_st_loop, 4, 1);
    audio_sound_gain(global.windSound, 0, 0);
}

audio_sound_gain(global.phaseSound, 0, 2000);
audio_sound_gain(global.peakSound, 1, 2000);
audio_sound_gain(global.windSound, 1, 2000);

if (ds_map_find_value(global.weatherDataMap, "thunderstrom"))
{
    if (!alarm[0])
        alarm[0] = (room_speed * 15) + random(room_speed * 10);
}

with (o_shader_start)
    saturationRain = -(other.saturationMax * other.gain);
