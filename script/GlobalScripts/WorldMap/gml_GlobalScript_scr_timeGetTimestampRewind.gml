function scr_timeGetTimestampRewind(arg0, arg1, arg2 = 1)
{
    var _timeModifier = 1;
    
    switch (arg2)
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
    
    return max(arg0 + (arg1 * _timeModifier), 0);
}
