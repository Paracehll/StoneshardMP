alarm[4] = 4;

if (instance_exists(owner) && owner.object_index == o_astral_phantasm)
{
    var _owner = owner;
    
    with (target)
    {
        if (x != draw_x || y != draw_y)
        {
            with (scr_guiAnimation(8879, 1, 1, 0))
            {
                scr_audio_play_at(2462);
                scr_set_lt();
                image_xscale = (x < _owner.x) ? -1 : 1;
            }
        }
        else if (other.is_data_exist)
        {
            instance_destroy(other.id);
        }
    }
}
