event_inherited();
is_next_turn = true;

with (owner)
{
    if (animation_state != "ForceEnd")
    {
        with (scr_skill_set_animation(15236, "ForceEnd", 0, 0))
            scr_set_lt();
        
        scr_audio_play_at(461);
    }
    else
    {
        instance_destroy(other.id);
    }
}
