if (scr_instance_exists_in_list(object_index, target.buffs))
{
    event_inherited();
}
else
{
    var _duration = 240;
    
    with (target)
    {
        var _bad_trip = scr_instance_exists_in_list(5955);
        var _buff = scr_instance_exists_in_list(5956);
        
        if (!_buff)
            _buff = scr_instance_exists_in_list(6130);
        
        if (!_buff)
            _buff = _bad_trip;
        
        if (_buff)
        {
            if (!_bad_trip)
                instance_destroy(_buff);
            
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
        else
        {
            _buff = scr_instance_exists_in_list(5938);
            
            if (_buff)
            {
                if (_buff.stage > 2)
                {
                    other.duration += _buff.duration;
                    
                    with (_buff)
                    {
                        stage = 1;
                        instance_destroy();
                    }
                }
            }
        }
    }
}
