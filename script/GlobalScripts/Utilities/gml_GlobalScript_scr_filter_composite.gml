function scr_filter_composite()
{
    var _count = argument_count;
    var _filters = array_create(_count);
    
    for (var i = 0; i < _count; i++)
        _filters = argument[i];
    
    return method(
    {
        filters: _filters,
        count: _count
    }, function(arg0, arg1, arg2, arg3)
    {
        for (var i = 0; i < count; i++)
        {
            if (!self.filters[i](arg0, arg1, arg2, arg3))
                return false;
        }
        
        return true;
    });
}
