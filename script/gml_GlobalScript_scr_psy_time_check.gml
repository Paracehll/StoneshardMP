function scr_psy_time_check(arg0, arg1, arg2 = 1)
{
    var _result = false;
    
    with (o_player)
    {
        if (ds_map_find_value(psyData, arg0) == -1)
        {
            ds_map_set(psyData, arg0, scr_timeGetTimestamp());
            _result = true;
            return _result;
        }
        
        var _passed = scr_timeGetPassed(ds_map_find_value(psyData, arg0), arg2);
        
        if (_passed > arg1)
        {
            ds_map_set(psyData, arg0, scr_timeGetTimestamp());
            _result = true;
        }
    }
    
    return _result;
}
