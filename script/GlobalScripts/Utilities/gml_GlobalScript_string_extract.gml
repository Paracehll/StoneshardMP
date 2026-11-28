function string_extract(arg0, arg1, arg2)
{
    var s = arg0;
    var se = arg1;
    var i = arg2;
    var l = string_length(se) - 1;
    
    repeat (i)
        s = string_delete(s, 1, string_pos(se, s) + l);
    
    s = string_delete(s, string_pos(se, s), string_length(s));
    return s;
}
