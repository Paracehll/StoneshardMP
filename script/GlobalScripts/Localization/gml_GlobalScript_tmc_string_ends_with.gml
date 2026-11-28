function tmc_string_ends_with(arg0, arg1, arg2)
{
    var s1 = tmc_string_reverse(arg0);
    var s2 = tmc_string_reverse(arg1);
    var cs = arg2;
    
    if (!cs)
    {
        s1 = string_lower(s1);
        s2 = string_lower(s2);
    }
    
    return string_pos(s2, s1) == 1;
}
