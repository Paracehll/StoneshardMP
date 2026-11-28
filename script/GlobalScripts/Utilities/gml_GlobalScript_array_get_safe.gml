function array_get_safe(arg0, arg1)
{
    return array_get(arg0, clamp(arg1, 0, array_length(arg0) - 1));
}

function array_try_get(arg0, arg1)
{
    if (arg1 > -1 && array_length(arg0) > arg1)
        return arg0[arg1];
    
    return undefined;
}
