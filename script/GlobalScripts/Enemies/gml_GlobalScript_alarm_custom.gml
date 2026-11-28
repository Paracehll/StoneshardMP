function alarm_custom()
{
    return 
    {
        time: global.currentFrame,
        is_activated: true
    };
}

function alarm_time(arg0, arg1)
{
    with (arg0)
    {
        time = global.currentFrame + arg1;
        is_activated = false;
    }
}

function alarm_check(arg0)
{
    var _result = false;
    
    with (arg0)
    {
        if (!is_activated)
        {
            if (global.currentFrame > time)
            {
                is_activated = true;
                _result = true;
            }
        }
    }
    
    return _result;
}
