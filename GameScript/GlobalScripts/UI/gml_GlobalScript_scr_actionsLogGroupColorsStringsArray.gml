function scr_actionsLogGroupColorsStringsArray(arg0)
{
    var _ungroupedArrayHeight = array_height_2d(arg0);
    var _groupedArray = false;
    var _groupedArrayHeight = 1;
    var _array = false;
    _groupedArray[0][0] = arg0[0][0];
    _groupedArray[0][1] = arg0[0][1];
    _groupedArray[0][2] = 1;
    
    for (var _i = 1; _i < _ungroupedArrayHeight; _i++)
    {
        var _duplicate = false;
        
        for (var _j = 0; _j < _groupedArrayHeight; _j++)
        {
            if (_groupedArray[_j][0] == arg0[_i][0] && _groupedArray[_j][1] == arg0[_i][1])
            {
                _groupedArray[_j][2]++;
                _duplicate = true;
                break;
            }
        }
        
        if (!_duplicate)
        {
            _groupedArray[_groupedArrayHeight][0] = arg0[_i][0];
            _groupedArray[_groupedArrayHeight][1] = arg0[_i][1];
            _groupedArray[_groupedArrayHeight][2] = 1;
            _groupedArrayHeight = array_height_2d(_groupedArray);
        }
    }
    
    var _space = scr_actionsLogGetSpace();
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    
    for (var _i = 0; _i < _groupedArrayHeight; _i++)
    {
        var _color = _groupedArray[_i][0];
        var _string = _groupedArray[_i][1];
        var _amount = _groupedArray[_i][2];
        
        if (_amount > 1)
            _string += (_space + _openRoundBracket + string(_amount) + _closeRoundBracket);
        
        _array[_i][0] = _color;
        _array[_i][1] = _string;
    }
    
    return _array;
}
