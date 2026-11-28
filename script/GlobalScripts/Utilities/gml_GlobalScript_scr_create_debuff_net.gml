function scr_create_debuff_net(arg0, arg1, arg2 = 12)
{
    if (instance_exists(arg0))
    {
        var _decrement = 2;
        var _duration = 8;
        var _size = arg0.size;
        
        if (_size == "medium")
        {
            _decrement = 4;
            _duration = 6;
        }
        else if (_size == "large")
        {
            _decrement = 12;
            _duration = 3;
        }
        
        with (scr_effect_create(5926, _duration, arg0, arg0))
        {
            save_counter = arg2 - _decrement;
            return id;
        }
    }
}
