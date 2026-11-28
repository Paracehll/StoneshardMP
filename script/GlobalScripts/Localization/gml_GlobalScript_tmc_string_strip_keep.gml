function tmc_string_strip_keep(arg0, arg1)
{
    var src = arg0;
    var keep = arg1;
    var last = string_length(arg0) + 1;
    var ret = "";
    
    for (var i = 1; i < last; i++)
    {
        var c = string_char_at(src, i);
        
        if (string_pos(c, keep))
            ret += c;
    }
    
    return ret;
}
