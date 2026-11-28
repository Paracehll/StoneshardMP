function tmc_string_pos_from(arg0, arg1, arg2)
{
    var pos = arg2;
    var s2 = arg0;
    var s1 = tmc_string_right_of(arg1, pos);
    var p = string_pos(s2, s1);
    
    if (p)
        p += (pos - 1);
    
    return p;
}
