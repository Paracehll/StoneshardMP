event_inherited();

with (child)
    instance_destroy();

audio_sound_gain(snd, 0, 1000);

with (instance_create_depth(x, y, 0, o_audio_stopper))
    snd = other.snd;
