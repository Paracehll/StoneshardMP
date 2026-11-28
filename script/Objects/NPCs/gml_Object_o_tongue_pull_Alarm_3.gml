event_user(0);

if (instance_exists(owner))
{
    with (instance_create_depth(x, y, 0, o_tongue_back))
    {
        target = other.owner;
        var _array = scr_findMaskCenter(target);
        direction = point_direction(x, y, _array[0], _array[1]);
        scr_audio_play_at(other.end_sound);
    }
}

instance_destroy();
