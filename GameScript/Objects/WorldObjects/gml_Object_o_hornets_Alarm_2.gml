event_inherited();
owner = instance_nearest(x, y, o_hornethive);

if (audio_emitter_exists(sound_emitter))
    audio_play_sound_on(sound_emitter, snd_deathstinger_loop, 1, 3);
