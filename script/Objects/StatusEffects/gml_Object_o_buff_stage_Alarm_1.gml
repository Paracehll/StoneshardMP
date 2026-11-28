var _exist = false;

with (object_index)
{
    if (id != other.id)
    {
        if (target == other.target)
        {
            _exist = true;
            stage = other.stage;
            first_turn = true;
            duration = max(duration, other.duration + 1);
            
            with (target)
                scr_audio_play_at(other.buff_snd);
            
            event_user(11);
        }
    }
}

if (_exist)
{
    destroy_anim = false;
    actionsLogDrop = false;
    instance_destroy();
    exit;
}
