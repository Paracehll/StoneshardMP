event_inherited();

if (!audio_is_playing(snd_whisper_effect2))
    snd_loop = audio_play_sound(snd_whisper_effect2, 4, 1);

event_user(0);

if (instance_number(object_index) > 1)
    instance_destroy();
