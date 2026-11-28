function scr_console_time_help()
{
    return [["time [change [time...]] | [scale [amount]]", green], ["Команда позволяющая работать с внутриигровым временем.", gray], ["Опции:", white], ["change: Команда добавляет к текущему времени заданное.", gray], ["time...: Количество времени которое следует добавить в формате [seconds,minutes,hours,days,months].", gray], ["\tseconds: Количество секунд.(по умолчанию 0).", gray], ["\tminutes: Количество минут.(по умолчанию 0).", gray], ["\thours: Количество часов.(по умолчанию 0).", gray], ["\tdays: Количество дней.(по умолчанию 0).", gray], ["\t months: Количество месяцев.(по умолчанию 0).", gray], ["scale: Команда позволяет изменить скорость течения времени в игре.", gray], ["\tamount: Коэффициент скорости.(по умолчанию 1).", gray]];
}

function scr_console_time_change()
{
}

function scr_console_time_process(arg0)
{
    var __try_parse_strip_suffix = function(arg0, arg1)
    {
        var _string_length = string_length(arg0);
        var _suffix_length = string_length(arg1);
        var _processed_string = string_delete(arg0, (_string_length - _suffix_length) + 1, _suffix_length);
        var _result = scr_string_try_parse_const(_processed_string);
        
        if (!is_numeric(_result))
        {
            print_e("invalid time parameter", arg1);
            return 0;
        }
        
        return _result;
    };
    
    var _seconds = 0;
    var _minutes = 0;
    var _hours = 0;
    var _days = 0;
    var _weeks = 0;
    var _months = 0;
    var _count = array_length(arg0);
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _part = arg0[i];
        
        if (string_ends_with(_part, "mon"))
            _months = __try_parse_strip_suffix(_part, "mon");
        else if (string_ends_with(_part, "w"))
            _weeks = __try_parse_strip_suffix(_part, "w");
        else if (string_ends_with(_part, "d"))
            _days = __try_parse_strip_suffix(_part, "d");
        else if (string_ends_with(_part, "h"))
            _hours = __try_parse_strip_suffix(_part, "h");
        else if (string_ends_with(_part, "m"))
            _minutes = __try_parse_strip_suffix(_part, "m");
        else if (string_ends_with(_part, "s"))
            _seconds = __try_parse_strip_suffix(_part, "s");
        else if (is_numeric(_part))
            _hours = _part;
        else
            print_e("invalid time unit parameter", _part);
        
        i--;
    }
    
    return [_seconds, _minutes, _hours, _days + (_weeks * 7), _months];
}

function scr_console_time_autocompletion(arg0, arg1, arg2, arg3)
{
    if (array_length(arg2) < 3)
        exit;
    
    if (arg2[1] == "change")
    {
        var _units = ["s", "m", "h", "d", "w", "mon"];
        var _value = array_try_get(arg2, arg1) ?? 1;
        var _count = array_length(_units);
        var _hints = [];
        
        for (var i = 0; i < _count; i++)
            array_push(_hints, new ConsoleAutoHint(string(_value) + _units[i]));
        
        return _hints;
    }
}
