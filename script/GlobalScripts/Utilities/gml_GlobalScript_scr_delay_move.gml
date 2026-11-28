function scr_delay_move()
{
    var _result = -4;
    
    with (instance_create_depth(x, y, 0, o_delayed_move))
    {
        target = other.id;
        _result = id;
    }
    
    with (o_player)
        context_target_id = other.id;
    
    return _result;
}
