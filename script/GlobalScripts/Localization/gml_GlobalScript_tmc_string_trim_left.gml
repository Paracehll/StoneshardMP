function tmc_string_trim_left(arg0)
{
    var r = arg0;
    var l = string_length(r);
    var l2 = l;
    var p = 1;
    
    for (var i = 0; i < l2; i++)
    {
        if (ord(string_char_at(r, p)) > 32)
            break;
        
        p++;
        l--;
    }
    
    if (l <= 0)
        return "";
    
    return "" + string_copy(r, p, l);
}
