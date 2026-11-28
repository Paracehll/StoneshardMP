function scr_dungeonGetConnectByType(arg0, arg1)
{
    var _size = array_length(arg1);
    var _rightConnector = array_create(0);
    
    for (var i = 0; i < _size; i++)
    {
        var connect = arg1[i];
        
        if (!__is_undefined(connect) && connect.Type == arg0)
            array_push(_rightConnector, connect);
    }
    
    return _rightConnector;
}
