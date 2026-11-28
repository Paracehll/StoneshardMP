function tmc_string_strip_exclude(arg0, arg1)
{
    var src = arg0;
    var exclude = arg1;
    var last = string_length(arg0) + 1;
    var ret = "";
    
    for (var i = 1; i < last; i++)
    {
        var c = string_char_at(src, i);
        
        if (0 == string_pos(c, exclude))
            ret += c;
    }
    
    return ret;
}
