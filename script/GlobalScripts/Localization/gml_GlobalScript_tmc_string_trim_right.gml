function tmc_string_trim_right(arg0)
{
    var r = arg0;
    var l = string_length(r);
    var p = l;
    
    for (var i = 0; i < l; i++)
    {
        if (ord(string_char_at(r, p)) > 32)
            break;
        
        p--;
    }
    
    if (p <= 0)
        return "";
    
    return "" + string_copy(r, 1, p);
}
