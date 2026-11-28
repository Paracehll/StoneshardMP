var _exist = false;

with (object_index)
{
    if (id != other.id)
    {
        if (owner.id == other.owner.id)
        {
            _exist = true;
            stage = other.stage;
            first_turn = true;
            duration = max(duration, other.duration + 1);
        }
    }
}

if (_exist)
{
    with (target)
    {
        scr_guiAnimation_ext(x, y, 6598);
        scr_audio_play_at(other.buff_snd);
    }
    
    destroy_anim = false;
    actionsLogDrop = false;
    instance_destroy();
    exit;
}
