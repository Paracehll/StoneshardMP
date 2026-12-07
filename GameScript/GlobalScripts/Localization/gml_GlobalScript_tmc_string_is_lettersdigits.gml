function tmc_string_is_lettersdigits(arg0)
{
    if (arg0 == "")
        return 0;
    
    return string_lettersdigits(arg0) == arg0;
}
