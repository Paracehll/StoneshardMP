function scr_noise_source_produce()
{
    var _action = argument[0];
    var _source = id;
    var _power = 0;
    
    if (argument_count >= 2)
        _source = argument[1];
    
    if (argument_count >= 3)
        _power = scr_alarm_get_noise_power(_action, argument[2]);
    else
        _power = scr_alarm_get_noise_power(_action);
    
    if (!instance_exists(_source))
        exit;
    
    with (_source)
        scr_noise_produce(_power, grid_x, grid_y, id);
}
