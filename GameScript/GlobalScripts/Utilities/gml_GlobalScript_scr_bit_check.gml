function scr_bit_check()
{
    if (argument_count == 2)
        return (argument[0] & argument[1]) != 0;
    
    for (var i = 1; i < argument_count; i++)
    {
        if ((argument[0] & argument[i]) != 0)
            return true;
    }
    
    return false;
}
