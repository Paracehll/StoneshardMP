function scr_dialog_text_choose_gender(arg0)
{
    var _sep = " / ";
    var _index = 0;
    
    if (__is_undefined(arg0))
    {
        arg0 = "not found";
        return arg0;
    }
    
    if (instance_exists(o_player) && scr_atr("sexKey") == "Female")
        _index = 1;
    
    arg0 = scr_dialogue_text_choose_gender_pre(arg0, _index);
    
    if (string_pos(_sep, arg0))
        return string_extract(arg0, _sep, _index);
    
    return arg0;
}

function scr_dialogue_text_choose_gender_pre(arg0, arg1)
{
    var _str = string_replace_all(arg0, "~/~", "~&SLASH~");
    var _result = "";
    
    while (true)
    {
        var _start = string_pos("[", _str);
        var _end = string_pos("]", _str);
        
        if (_end > _start)
        {
            var _count = _end - _start;
            var _slice = string_copy(_str, _start + 1, _count - 1);
            _result += string_copy(_str, 1, _start - 1);
            
            if (string_length(_slice))
            {
                if (string_pos("\\/", _slice) == 0 && string_pos("/", _slice) >= 1)
                {
                    var _parts = string_split_custom(_slice, "/");
                    _result += string_trim(_parts[clamp(arg1, 0, array_length(_parts) - 1)]);
                }
                else
                {
                    _result += string_replace_all("[" + _slice + "]", "\\/", "/");
                }
            }
            
            _str = string_delete(_str, 1, _end);
        }
        else
        {
            _result += _str;
            break;
        }
    }
    
    return string_replace_all(_result, "~&SLASH~", "~/~");
}
