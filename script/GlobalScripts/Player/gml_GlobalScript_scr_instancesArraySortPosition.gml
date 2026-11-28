function scr_instancesArraySortPosition(arg0)
{
    static _compareFunction = function(arg0, arg1)
    {
        var _distance1 = -1;
        var _distance2 = -1;
        
        with (arg0)
            _distance1 = point_distance(0, 0, x, y);
        
        with (arg1)
            _distance2 = point_distance(0, 0, x, y);
        
        return sign(arg1 - arg1);
    };
    
    array_sort(arg0, _compareFunction);
    return arg0;
}
