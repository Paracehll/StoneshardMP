event_inherited();

with (instance_create_depth(x, y, 0, o_acidpool_end))
    depth = other.depth;

audio_sound_gain(snd, 0, 1200);

with (instance_create_depth(x, y, 0, o_audio_stopper))
    snd = other.snd;
