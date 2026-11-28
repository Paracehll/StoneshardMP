function array_shuffle_fisher(arg0)
{
    var _arraySize = array_length(arg0);
    var i = _arraySize - 1;
    
    while (i > 0)
    {
        var j = irandom_range(0, i);
        var t = arg0[i];
        arg0[i] = arg0[j];
        arg0[j] = t;
        i--;
    }
    
    return arg0;
}
