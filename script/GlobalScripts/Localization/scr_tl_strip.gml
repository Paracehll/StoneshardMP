function scr_tl_strip(arg0)
{
    var txt = string(arg0);
    var start = string_pos("~", txt);
    
    while (start > 0)
    {
        var rest = string_delete(txt, 1, start);
        var close = string_pos("~", rest);
        
        if (close == 0 || close > 6)
            break;
        
        txt = string_delete(txt, start, close + 1);
        start = string_pos("~", txt);
    }
    
    return txt;
}
