function easeInOutQuint()
{
    var _time = argument[0];
    var _begin = argument[1];
    var _change = argument[2];
    var _duration = argument[3];
    _time /= (_duration / 2);
    
    if (_time < 1)
    {
        return ((_change / 2) * power(_time, 5)) + _begin;
    }
    else
    {
        _time -= 2;
        return ((_change / 2) * (power(_time, 5) + 2)) + _begin;
    }
}
