function tmc_string_starts_with(arg0, arg1, arg2)
{
    var s1 = arg0;
    var s2 = arg1;
    var cs = arg2;
    
    if (!cs)
    {
        s1 = string_lower(s1);
        s2 = string_lower(s2);
    }
    
    return string_pos(s2, s1) == 1;
}
