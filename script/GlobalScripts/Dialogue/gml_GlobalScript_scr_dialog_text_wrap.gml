function scr_dialog_text_wrap(arg0)
{
    var _count = string_count("\n", arg0);
    text_wrap_max_number = _count;
    
    if (!(global.language == 3 || global.language == 11) && _count == 0)
        return arg0;
    
    var _text = string_extract(arg0, "\n", text_wrap_number);
    return _text;
}
