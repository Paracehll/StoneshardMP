function scr_real_lite(arg0)
{
    if (is_real(arg0))
        return arg0;
    
    if (is_string(arg0) && string_length(string_digits(arg0)) > 0)
        return real(arg0);
    
    return 0;
}
