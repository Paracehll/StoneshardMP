function scr_linear_chance()
{
    var result = irandom(argument_count - 1);
    
    if (scr_chance_value(argument[0]))
        result = 0;
    
    if (argument_count > 1)
    {
        if (scr_chance_value(argument[1]))
            result = 1;
    }
    
    if (argument_count > 2)
    {
        if (scr_chance_value(argument[2]))
            result = 2;
    }
    
    if (argument_count > 3)
    {
        if (scr_chance_value(argument[3]))
            result = 3;
    }
    
    if (argument_count > 4)
    {
        if (scr_chance_value(argument[4]))
            result = 4;
    }
    
    if (argument_count > 5)
    {
        if (scr_chance_value(argument[5]))
            result = 5;
    }
    
    if (argument_count > 6)
    {
        if (scr_chance_value(argument[6]))
            result = 6;
    }
    
    if (argument_count > 7)
    {
        if (scr_chance_value(argument[7]))
            result = 7;
    }
    
    if (argument_count > 8)
    {
        if (scr_chance_value(argument[8]))
            result = 8;
    }
    
    if (argument_count > 9)
    {
        if (scr_chance_value(argument[9]))
            result = 9;
    }
    
    if (argument_count > 10)
    {
        if (scr_chance_value(argument[10]))
            result = 10;
    }
    
    return result;
}
