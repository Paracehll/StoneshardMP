function scr_timeGetPartsArray(arg0, arg1 = 1)
{
    var _months = 0;
    var _days = 0;
    var _hours = 0;
    var _minutes = 0;
    var _seconds = 0;
    
    switch (arg1)
    {
        case 0:
            _months = arg0 div 2073600;
            arg0 -= (_months * 2073600);
            _days = arg0 div 86400;
            arg0 -= (_days * 86400);
            _hours = arg0 div 3600;
            arg0 -= (_hours * 3600);
            _minutes = arg0 div 60;
            arg0 -= (_minutes * 60);
            _seconds = arg0;
            break;
        
        case 1:
            _months = arg0 div 43200;
            arg0 -= (_months * 43200);
            _days = arg0 div 1440;
            arg0 -= (_days * 1440);
            _hours = arg0 div 60;
            arg0 -= (_hours * 60);
            _minutes = arg0;
            break;
        
        case 3:
            _days = arg0;
            break;
        
        case 4:
            _months = arg0;
    }
    
    return [_months, _days, _hours, _minutes, _seconds];
}
