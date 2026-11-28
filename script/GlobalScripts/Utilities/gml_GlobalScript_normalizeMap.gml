function normalizeMap(arg0, arg1, arg2, arg3)
{
    var zz = arg0;
    var _max = arg1;
    var _valmin = arg2;
    var _valmax = arg3;
    
    if (zz >= (_max * _valmin) && zz <= (_max * _valmax))
        return 1;
    else
        return 0;
}
