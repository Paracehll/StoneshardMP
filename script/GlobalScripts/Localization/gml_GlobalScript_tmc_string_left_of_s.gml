function tmc_string_left_of_s(arg0, arg1, arg2)
{
    var s = arg0;
    var ss = arg1;
    var ci = arg2;
    var s_actual = s;
    var ss_actual = ss;
    
    if (ci)
    {
        s_actual = string_lower(s);
        ss_actual = string_lower(ss);
    }
    
    var pos = string_pos(ss_actual, s_actual);
    
    if (pos == 0)
        return "";
    
    return string_copy(s, 1, max(0, pos - 1));
}
