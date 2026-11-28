function scr_real(arg0)
{
    if (tmc_string_is_digits(arg0) == 0)
        return 0;
    
    return real(arg0);
}
