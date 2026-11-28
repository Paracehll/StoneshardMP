function scr_GetParametr(arg0, arg1, arg2)
{
    var rowIndex = 0;
    
    for (var i = 0; i < array_length(arg0); i++)
    {
        var _arr = arg0[i][0];
        
        if (_arr == arg1)
        {
            rowIndex = i;
            break;
        }
    }
    
    for (var i = 0; i < array_length(arg0[rowIndex]); i++)
    {
        if (arg0[0][i] == arg2)
            return arg0[rowIndex][i];
    }
    
    return 0;
}
