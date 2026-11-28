function scr_instancesArraySortDepth(arg0, arg1 = false)
{
    static _compareFunction = function(arg0, arg1)
    {
        var _result = 0;
        var _instance1Depth = arg0.depth;
        var _instance2Depth = arg1.depth;
        
        if (_instance1Depth < _instance2Depth)
            _result = 1;
        else if (_instance1Depth > _instance2Depth)
            _result = -1;
        else
            _result = sign(real(arg1.id) - real(arg0.id));
        
        return _result;
    };
    
    array_sort(arg0, _compareFunction);
    
    if (arg1)
        array_reverse_ext(arg0);
    
    return arg0;
}
