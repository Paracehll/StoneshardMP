function tmc_string_reverse(arg0)
{
    var s = arg0;
    var l = string_length(s);
    var r = "";
    
    for (var i = l; i > 0; i--)
        r += string_char_at(s, i);
    
    return r;
}
