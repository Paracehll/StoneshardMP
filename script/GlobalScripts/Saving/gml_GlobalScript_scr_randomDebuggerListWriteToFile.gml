function scr_randomDebuggerListWriteToFile(arg0, arg1, arg2)
{
    var _randomDebugDataListSize = ds_list_size(arg0);
    var _date = date_current_datetime();
    var _dateSeed = date_date_string(_date) + " - " + date_time_string(_date) + " | " + string(arg1);
    var _randomDebugDataTextFull = _dateSeed;
    var _randomDebugDataTextShort = _dateSeed;
    
    for (var _i = 0; _i < _randomDebugDataListSize; _i++)
    {
        var _randomDebugData = ds_list_find_value_ext(arg0, _i, -1);
        
        if (_randomDebugData != -1)
        {
            _randomDebugDataTextFull += "\n";
            _randomDebugDataTextShort += "\n";
            _randomDebugDataTextFull += (string(_i) + " | " + scr_randomDebugEntryToString(_randomDebugData));
            _randomDebugDataTextShort += (string(_i) + " | " + scr_randomDebugEntryToString(_randomDebugData, false));
        }
    }
    
    scr_fileSave(working_directory + "randomDebugger/", arg2 + "_full.txt", _randomDebugDataTextFull);
    scr_fileSave(working_directory + "randomDebugger/", arg2 + "_short.txt", _randomDebugDataTextShort);
}
