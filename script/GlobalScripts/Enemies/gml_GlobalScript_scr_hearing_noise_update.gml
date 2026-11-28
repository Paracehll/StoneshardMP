function scr_hearing_noise_update()
{
    var _action = argument[0];
    var _source = id;
    
    if (argument_count >= 2)
        _source = argument[1];
    
    if (!instance_exists(o_state_megalomania))
        return false;
    
    if (instance_exists(o_player) && instance_exists(_source))
    {
        if (!_source.visible)
        {
            if (scr_hearing_source_in_radius(_source))
            {
                var _hearingPower = 0.1;
                
                if (instance_exists(o_pass_skill_trailblazer) && o_pass_skill_trailblazer.is_open)
                    _hearingPower = 0.2;
                
                var _noisePower = scr_alarm_get_noise_power(_action);
                var _hearingChance = _noisePower * o_player.PRC * _hearingPower;
                
                if (scr_chance_value(_hearingChance))
                    scr_hearing_indicator_create(_source);
            }
        }
    }
}
