function tmc_string_is_letters(arg0)
{
    if (arg0 == "")
        return 0;
    
    return string_letters(arg0) == arg0;
}
