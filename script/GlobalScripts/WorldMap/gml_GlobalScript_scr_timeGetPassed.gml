function scr_timeGetPassed(arg0, arg1 = 1)
{
    var _differenceMinutes = max(0, scr_timeGetTimestamp() - arg0);
    var _timeModifier = 1;
    
    switch (arg1)
    {
        case 2:
            _timeModifier = 60;
            break;
        
        case 3:
            _timeModifier = 1440;
            break;
        
        case 4:
            _timeModifier = 43200;
            break;
    }
    
    return _differenceMinutes div _timeModifier;
}
