event_inherited();

if (snd_loop)
{
    audio_sound_gain(snd_loop, 0, 1500);
    
    with (instance_create_depth(x, y, 0, o_audio_stopper))
        snd = other.snd_loop;
}

if (duration <= 0)
    scr_effect_create(5962, 30, target, target);
