function scr_timeFormat(arg0, arg1 = 1)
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
        
        case 2:
            __show_debug_message(arg0);
            _months = arg0 div 720;
            arg0 -= (_months * 720);
            _days = arg0 div 24;
            arg0 -= (_days * 24);
            _hours = arg0;
            break;
        
        case 3:
            _months = arg0 div 30;
            arg0 -= (_months * 30);
            _days = arg0;
            break;
        
        case 4:
            _months = arg0;
            break;
    }
    
    var _format = "";
    var _space = scr_actionsLogGetSpace();
    
    if (_months > 0)
        _format += (string(_months) + _space + scr_pluralFormChoose(_months, ds_list_find_value(global.other_hover, 82)));
    
    if (_days > 0)
    {
        if (_format != "")
            _format += _space;
        
        _format += (string(_days) + _space + scr_pluralFormChoose(_days, ds_list_find_value(global.other_hover, 53)));
    }
    
    if (_hours > 0)
    {
        if (_format != "")
            _format += _space;
        
        _format += (string(_hours) + _space + scr_pluralFormChoose(_hours, ds_list_find_value(global.other_hover, 74)));
    }
    
    if (_minutes > 0)
    {
        if (_format != "")
            _format += _space;
        
        _format += (string(_minutes) + _space + scr_pluralFormChoose(_minutes, ds_list_find_value(global.other_hover, 81)));
    }
    
    if (_seconds > 0)
    {
        if (_format != "")
            _format += _space;
        
        _format += (string(_seconds) + _space + scr_pluralFormChoose(_seconds, ds_list_find_value(global.other_hover, 80)));
    }
    
    return _format;
}
