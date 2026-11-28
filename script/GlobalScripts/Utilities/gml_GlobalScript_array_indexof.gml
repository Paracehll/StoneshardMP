function array_indexof(arg0, arg1)
{
    var len = array_length(arg0);
    
    for (var i = 0; i < len; i++)
    {
        if (arg0[i] == arg1)
            return i;
    }
    
    return -1;
}
