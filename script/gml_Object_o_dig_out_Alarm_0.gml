if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        var _distance = scr_tile_distance(id, target);
        var _target = target;
        var _tile = -4;
        
        if (_distance <= 4)
        {
            _tile = scr_tile_around_target(_target, _distance);
            
            if (!array_length(_tile))
            {
                _tile[0] = x;
                _tile[1] = y;
            }
            else
            {
                _tile[0] = _target.x + _tile[0];
                _tile[1] = _target.y + _tile[1];
            }
        }
        else
        {
            _tile = scr_get_back_tiles(id, _target, 4, 1);
        }
        
        scr_change_coordinat(_tile[0], _tile[1], id, true);
        scr_skill_set_animation(15943, "digout_out", 1, 0);
        scr_audio_play_at(sound_out);
    }
}

event_inherited();
