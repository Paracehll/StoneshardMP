function tmc_string_right_of_s(arg0, arg1, arg2)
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
    
    var l = string_length(s);
    var sl = string_length(ss);
    pos += sl;
    return string_copy(s, pos, max(0, (1 + l) - pos));
}
