function scr_dayNightGetColorRGB(arg0)
{
    var _timePeriodsArray = global.dayNightPeriodsArray;
    var _timePeriodsArrayLength = array_length(_timePeriodsArray);
    var _hours = ds_map_find_value(global.timeDataMap, "hours");
    var _minutes = ds_map_find_value(global.timeDataMap, "minutes");
    var _colorR = 255;
    var _colorG = 255;
    var _colorB = 255;
    
    for (var _i = 0; _i < _timePeriodsArrayLength; _i++)
    {
        var _periodArray = _timePeriodsArray[_i];
        var _periodStart = _periodArray[0];
        var _periodEnd = _periodArray[1];
        
        if (_hours >= _periodStart && _hours <= _periodEnd)
        {
            var _periodHours = (_periodEnd - _periodStart) + 1;
            var _hoursCurrent = _hours - _periodStart;
            var _colorStartArray = arg0[_i];
            var _colorEndArray = arg0[_i + 1];
            var _percentMinutes = ((_hoursCurrent * 60) + _minutes) / (_periodHours * 60);
            _colorR = lerp(_colorStartArray[0], _colorEndArray[0], _percentMinutes);
            _colorG = lerp(_colorStartArray[1], _colorEndArray[1], _percentMinutes);
            _colorB = lerp(_colorStartArray[2], _colorEndArray[2], _percentMinutes);
            break;
        }
    }
    
    return [_colorR, _colorG, _colorB];
}
