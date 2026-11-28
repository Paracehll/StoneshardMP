function scr_bs_split(arg0, arg1, arg2)
{
    var src = string(arg0);
    var delim = string(arg1);
    var dropEmpty = arg2;
    var out = [];
    var dl = string_length(delim);
    
    if (dl == 0)
        return [src];
    
    var p = string_pos(delim, src);
    
    while (p > 0)
    {
        var part = string_copy(src, 1, p - 1);
        
        if (!(dropEmpty && part == ""))
            array_push(out, part);
        
        src = string_delete(src, 1, (p - 1) + dl);
        p = string_pos(delim, src);
    }
    
    if (!(dropEmpty && src == ""))
        array_push(out, src);
    
    return out;
}
