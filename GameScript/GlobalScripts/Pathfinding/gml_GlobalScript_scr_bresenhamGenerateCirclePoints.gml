function scr_bresenhamGenerateCirclePoints(arg0, arg1 = true)
{
    var _octantArray = [];
    var _circleArray = [];
    var _x = 0;
    var _y = arg0;
    var _decision = 1 - arg0;
    var _moveE = 3;
    var _moveSE = -(arg0 * 2) + 5;
    array_push(_octantArray, _x, _y, false);
    
    while (_x < _y)
    {
        if (_decision <= 0)
        {
            _decision += _moveE;
        }
        else
        {
            _decision += _moveSE;
            _moveSE += 2;
            _y--;
        }
        
        _moveE += 2;
        _moveSE += 2;
        _x++;
        array_push(_octantArray, _x, _y, false);
    }
    
    if (arg1)
    {
        _octantArrayLength = array_length(_octantArray);
        var _previousY = _octantArray[1];
        
        for (var _i = 3; _i < _octantArrayLength; _i += 3)
        {
            _x = _octantArray[_i];
            _y = _octantArray[_i + 1];
            
            if (_previousY != _y)
            {
                array_push(_octantArray, _x - 1, _y, true);
                _previousY = _y;
            }
        }
    }
    
    var _octantArrayLength = array_length(_octantArray);
    
    for (var _i = 0; _i < _octantArrayLength; _i += 3)
    {
        _x = _octantArray[_i];
        _y = _octantArray[_i + 1];
        var _extra = _octantArray[_i + 2];
        
        if (_x == 0 && _y == 0)
        {
            array_push(_circleArray, _x, _y);
        }
        else if (_x == 0 && _y != 0)
        {
            array_push(_circleArray, _x, _y, _x, -_y, _y, _x, -_y, _x);
        }
        else if (_y == 0 && _x != 0)
        {
            array_push(_circleArray, _x, _y, -_x, _y, _y, _x, _y, -_x);
        }
        else if (_x == _y)
        {
            array_push(_circleArray, _x, _y, -_x, _y, _x, -_y, -_x, -_y);
        }
        else
        {
            if (_extra || ((_x + 1) != _y && (_y + 1) != _x))
                array_push(_circleArray, _y, _x, -_y, _x, _y, -_x, -_y, -_x);
            
            array_push(_circleArray, _x, _y, -_x, _y, _x, -_y, -_x, -_y);
        }
    }
    
    return _circleArray;
}
