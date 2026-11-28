var _duration = 600;

with (target)
{
    var _bad_trip = scr_instance_exists_in_list(5955);
    var _buff = scr_instance_exists_in_list(5956);
    var _drunk = scr_instance_exists_in_list(5938);
    
    if (!_buff)
        _buff = scr_instance_exists_in_list(6130);
    
    if (!_buff)
        _buff = scr_instance_exists_in_list(602);
    
    if (!_buff)
        _buff = _drunk;
    
    if (!_buff)
        _buff = _bad_trip;
    
    if (_buff)
    {
        if (!_bad_trip)
        {
            instance_destroy(_buff);
            
            if (_buff != _drunk)
            {
                with (_drunk)
                    instance_destroy();
            }
        }
        
        with (other.id)
        {
            is_delete = true;
            instance_destroy();
        }
        
        if (_bad_trip)
            _bad_trip.duration = _duration;
        else
            scr_effect_create(5955, _duration, id, id);
    }
}
