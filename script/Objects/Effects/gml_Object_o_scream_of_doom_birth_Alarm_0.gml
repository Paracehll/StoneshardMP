event_inherited();

if (instance_exists(owner))
{
    if (owner.object_index == o_harpy)
        scr_audio_play_at(686);
    else
        scr_audio_play_at(1799);
}
