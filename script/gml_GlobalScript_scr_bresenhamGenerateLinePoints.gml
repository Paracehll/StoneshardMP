function scr_bresenhamGenerateLinePoints(arg0, arg1, arg2, arg3, arg4 = true)
{
    var _array = [];
    var _dx = arg2 - arg0;
    var _dy = arg3 - arg1;
    var _signX = (_dx < 0) ? -1 : 1;
    var _signY = (_dy < 0) ? -1 : 1;
    var _absDX = abs(_dx);
    var _absDY = abs(_dy);
    var _x = arg0;
    var _y = arg1;
    array_push(_array, _x, _y, false);
    
    if (_absDX > _absDY)
    {
        var _decision = (2 * _absDY) - _absDX;
        var _moveE = 2 * _absDY;
        var _moveSE = 2 * (_absDY - _absDX);
        
        repeat (_absDX)
        {
            if (_decision < 0)
            {
                _decision += _moveE;
            }
            else
            {
                _decision += _moveSE;
                _y += _signY;
                
                if (arg4)
                    array_push(_array, _x, _y, true);
            }
            
            _x += _signX;
            array_push(_array, _x, _y, false);
        }
    }
    else
    {
        var _decision = (2 * _absDX) - _absDY;
        var _moveE = 2 * _absDX;
        var _moveSE = 2 * (_absDX - _absDY);
        
        repeat (_absDY)
        {
            if (_decision < 0)
            {
                _decision += _moveE;
            }
            else
            {
                _decision += _moveSE;
                _x += _signX;
                
                if (arg4)
                    array_push(_array, _x, _y, true);
            }
            
            _y += _signY;
            array_push(_array, _x, _y, false);
        }
    }
    
    return _array;
}
