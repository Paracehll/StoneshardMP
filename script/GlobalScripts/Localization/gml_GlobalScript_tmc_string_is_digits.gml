function tmc_string_is_digits(arg0)
{
    if (arg0 == "")
        return 0;
    
    if (__is_undefined(arg0))
        return 0;
    
    if (string_count("-", arg0) == 0 && string_count(".", arg0) == 0)
        return string_digits(arg0) == arg0;
    else
        return string_to_real(arg0);
}
