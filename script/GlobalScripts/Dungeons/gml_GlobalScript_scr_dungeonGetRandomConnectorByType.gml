function scr_dungeonGetRandomConnectorByType(arg0, arg1)
{
    var _resultArray = [];
    var _size = array_length(arg0);
    
    for (var i = 0; i < _size; i++)
    {
        if (arg0[i].Type == arg1)
            array_push(_resultArray, arg0[i]);
    }
    
    _size = array_length(_resultArray);
    
    if (_size > 0)
    {
        var rnd = irandom_range(0, array_length(_resultArray) - 1);
        return _resultArray[rnd];
    }
    else
    {
        return -4;
    }
}
