function astar_type_get(arg0, arg1, arg2)
{
    var _result = 0;
    
    with (arg0)
    {
        if (arg1 < 0 || arg2 < 0 || arg1 >= width || arg2 >= height)
            break;
        
        var _offset = (arg1 + (arg2 * width)) * step;
        _result = buffer_peek(buffer, _offset, buffer_type);
    }
    
    return _result;
}
