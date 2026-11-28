event_inherited();

with (instance_create_depth(x, y, 0, o_bonelake_end))
{
    depth = other.depth;
    
    if (!audio_is_playing(snd_prologue_blood_puddle_end))
        scr_audio_play_at(1904);
}

audio_stop_sound(snd_prologue_statue_blood_puddle_loop);
scr_animation_blocker_delete();
