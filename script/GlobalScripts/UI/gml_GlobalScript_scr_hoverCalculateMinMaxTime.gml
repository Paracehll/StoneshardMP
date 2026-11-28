function scr_hoverCalculateMinMaxTime(arg0)
{
    var _iteration = array_length(arg0);
    var _maxTime = floor(arg0[0]);
    var _minTime = floor(arg0[0]);
    var _average = 0;
    
    for (var i = 0; i < _iteration; i++)
    {
        var _time = floor(arg0[i]);
        _average += _time;
        _maxTime = (_time > _maxTime) ? floor(_time) : _maxTime;
        _minTime = (_time < _minTime) ? floor(_time) : _minTime;
    }
    
    _average = _average div _iteration;
    return 
    {
        min: _minTime,
        max: _maxTime,
        average: _average,
        iteration: _iteration
    };
}
