var _drunk = scr_instance_exists_in_list(5938, target.buffs);
var _hangover = scr_instance_exists_in_list(602, target.buffs);

if (_drunk)
{
    with (_drunk)
    {
        duration += other.duration;
        event_user(5);
    }
    
    if (_hangover && _drunk.stage > 2)
    {
        _hangover.duration += _drunk.duration;
        
        with (_drunk)
        {
            stage = 1;
            instance_destroy();
        }
    }
    
    instance_destroy();
}
else if (_hangover)
{
    if (duration >= 240)
    {
        _hangover.duration += duration;
        stage = 1;
        instance_destroy();
    }
}
else
{
    event_perform_object(o_db_drugs, ev_alarm, 1);
}
