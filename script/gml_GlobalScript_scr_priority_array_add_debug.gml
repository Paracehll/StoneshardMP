function scr_priority_array_add_debug(arg0, arg1, arg2, arg3)
{
    var _i = arg0;
    var _j = arg1;
    var _value = arg2;
    var _name = arg3;
    
    if (_i < 0 || _j < 0)
        exit;
    
    tileArray[_i][_j] += _value;
    
    if (global.enemyinfo)
        tileArrayDebug[_i][_j] += (_name + string(_value) + " ");
}
