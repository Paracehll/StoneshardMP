function scr_hearing_indicator_create()
{
    var _source = id;
    
    if (argument_count >= 1)
        _source = argument[0];
    
    var _result = -4;
    
    if (instance_exists(o_player) && instance_exists(_source))
    {
        var _playerPRC = o_player.PRC;
        var _turnsMin = math_round(2 + (_playerPRC * 0.25));
        var _turnsMax = math_round(5 + (0.5 * _playerPRC));
        var _indicator = -4;
        
        with (o_hearing_indicator)
        {
            if (owner == _source)
            {
                _indicator = id;
                _result = _indicator;
                break;
            }
        }
        
        if (_indicator == -4)
            _indicator = instance_create_depth(-10000, -10000, 0, o_hearing_indicator);
        
        _result = _indicator;
        
        with (_indicator)
        {
            owner = _source;
            
            if (!is_player(owner))
            {
                if (instance_exists(o_pass_skill_trailblazer) && o_pass_skill_trailblazer.is_open)
                {
                    if (!scr_instance_exists_in_list(303, owner.buffs))
                        scr_effect_create(303, 1, owner, owner);
                }
            }
            
            turns = irandom_range(_turnsMin, _turnsMax);
        }
    }
    
    return _result;
}
