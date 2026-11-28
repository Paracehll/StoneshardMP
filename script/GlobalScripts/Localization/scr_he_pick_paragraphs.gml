function scr_he_pick_paragraphs(arg0, arg1)
{
    var _nl = "\n";
    var _sep = _nl + _nl;
    var _rest = arg0;
    var _picks = "," + arg1 + ",";
    var _out = "";
    
    for (var _i = 1; true; _i++)
    {
        var _p = string_pos(_sep, _rest);
        var _para = _rest;
        
        if (_p > 0)
            _para = string_copy(_rest, 1, _p - 1);
        
        if (string_pos("," + string(_i) + ",", _picks) > 0)
        {
            while (string_length(_para) > 0 && (string_char_at(_para, 1) == _nl || string_char_at(_para, 1) == " "))
                _para = string_delete(_para, 1, 1);
            
            while (string_length(_para) > 0 && (string_char_at(_para, string_length(_para)) == _nl || string_char_at(_para, string_length(_para)) == " "))
                _para = string_delete(_para, string_length(_para), 1);
            
            if (_para != "")
            {
                if (_out != "")
                    _out += _sep;
                
                _out += _para;
            }
        }
        
        if (_p <= 0)
            break;
        
        _rest = string_delete(_rest, 1, _p + 1);
    }
    
    return _out;
}
