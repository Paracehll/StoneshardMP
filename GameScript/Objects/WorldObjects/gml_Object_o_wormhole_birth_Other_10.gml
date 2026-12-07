var _is_execute = is_execute;
event_inherited();

if (!_is_execute && is_execute)
{
    var _duration = scr_skill_get_duration(3, owner);
    var _add_duration = 0;
    var _is_player_target = is_player(point);
    
    if (_is_player_target)
        _add_duration++;
    
    if (is_player(owner))
    {
        with (o_skill_wormhole_ico)
        {
            save_counter = _duration + 1;
            
            with (child_skill)
                save_counter = other.save_counter;
        }
    }
    
    with (spell)
    {
        duration = _duration + _add_duration;
        scr_animationCreate(x, y, 16874, -y - 20, true, true);
        scr_audio_play_at(388);
    }
    
    with (point)
    {
        if (!_is_player_target)
            _duration--;
        
        scr_effect_create(5204, _duration, id, other.owner);
    }
}
