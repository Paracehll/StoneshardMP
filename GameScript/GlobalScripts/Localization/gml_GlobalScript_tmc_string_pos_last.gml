function tmc_string_pos_last(arg0, arg1)
{
    var s2 = tmc_string_reverse(arg0);
    var s1 = tmc_string_reverse(arg1);
    var l = string_length(s1);
    var p = string_pos(s2, s1);
    
    if (p)
    {
        p = l - p;
        p++;
    }
    
    return p;
}
