function scr_minutesFormat(arg0)
{
    var _days = 0;
    var _hours = 0;
    var _colon = scr_actionsLogGetSymbol("colon");
    _days = arg0 div 1440;
    arg0 -= (_days * 1440);
    _hours = arg0 div 60;
    arg0 -= (_hours * 60);
    var _daysString = string(_days);
    var _hoursString = string(_hours);
    var _minutesString = string(arg0);
    
    if (string_length(_daysString) == 1)
        _daysString = "0" + _daysString;
    
    if (string_length(_hoursString) == 1)
        _hoursString = "0" + _hoursString;
    
    if (string_length(_minutesString) == 1)
        _minutesString = "0" + _minutesString;
    
    return _daysString + _colon + _hoursString + _colon + _minutesString;
}
