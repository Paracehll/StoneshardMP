function tmc_string_is_number(arg0)
{
    if (arg0 == "")
        return 0;
    
    return tmc_string_number(arg0) == arg0;
}
