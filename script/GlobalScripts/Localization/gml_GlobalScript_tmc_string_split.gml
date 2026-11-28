function tmc_string_split(arg0, arg1)
{
    var s = arg0;
    var d = arg1;
    var dlen = string_length(d);
    var slen = string_length(s);
    var delim = "";
    
    for (var i = 1; i <= dlen; i++)
        s = string_replace_all(s, string_char_at(d, i), delim);
    
    var c = "";
    var ret;
    ret[0] = 0;
    
    if (slen)
    {
        ret[0] = 1;
        ret[ret[0]] = "";
        
        for (var i = 1; i <= slen; i++)
        {
            c = string_char_at(s, i);
            
            if (c != delim)
            {
                ret[ret[0]] += c;
            }
            else
            {
                ret[0] = ret[0] + 1;
                ret[ret[0]] = "";
            }
        }
    }
    else
    {
        ret[0] = 1;
        ret[1] = "";
    }
    
    return ret;
}
