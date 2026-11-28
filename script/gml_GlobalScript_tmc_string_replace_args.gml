function tmc_string_replace_args()
{
    if (argument_count > 1)
    {
        var r = string(argument[0]);
        var i = argument_count - 1;
        
        while (i > 0)
        {
            r = string_replace_all(r, "%" + string(i - 1), string(argument[i]));
            i--;
        }
        
        return r;
    }
    
    return argument[0];
}
