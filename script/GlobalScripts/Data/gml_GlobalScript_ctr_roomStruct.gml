function ctr_roomStruct(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8 = []) constructor
{
    static Clone = function()
    {
        var _size = array_length(TilesArray);
        var _newTilesArray = array_create(_size);
        
        for (var i = 0; i < _size; i++)
        {
            var _tile = TilesArray[i].Clone();
            _newTilesArray[i] = _tile;
        }
        
        _size = array_length(ConnectorsArray);
        var _newConnectorsArray = array_create(_size);
        
        for (var i = 0; i < _size; i++)
        {
            var _connector = ConnectorsArray[i].Clone();
            _newConnectorsArray[i] = _connector;
        }
        
        _size = array_length(ActiveConnector);
        var _activeConnector = array_create(_size);
        
        for (var i = 0; i < _size; i++)
        {
            var _connector = ActiveConnector[i].Clone();
            _activeConnector[i] = _connector;
        }
        
        return new ctr_roomStruct(Name, _newTilesArray, Width, Height, X, Y, Type, _newConnectorsArray, _activeConnector);
    };
    
    static GetConnector = function(arg0)
    {
        var _size = array_length(ActiveConnector);
        
        for (var i = 0; i < _size; i++)
        {
            var _connector = ActiveConnector[i];
            
            if (_connector.Id == arg0)
            {
                return _connector.Clone();
                exit;
            }
        }
    };
    
    static DeleteConector = function(arg0, arg1 = false)
    {
        if (arg1)
        {
            var _size = array_length(ActiveConnector);
            
            for (var i = 0; i < _size; i++)
            {
                var _connector = ActiveConnector[i];
                
                if (_connector.Id == arg0)
                {
                    var _activeConnect = _connector.Clone();
                    array_delete(ActiveConnector, i, 1);
                    exit;
                }
            }
        }
        else
        {
            var _size = array_length(ConnectorsArray);
            
            for (var i = 0; i < _size; i++)
            {
                var _connector = ConnectorsArray[i];
                
                if (_connector.Id == arg0)
                {
                    var _activeConnect = _connector.Clone();
                    array_push(ActiveConnector, _activeConnect);
                    array_delete(ConnectorsArray, i, 1);
                    exit;
                }
            }
        }
    };
    
    Name = arg0;
    TilesArray = arg1;
    Width = arg2;
    Height = arg3;
    X = arg4;
    Y = arg5;
    Type = arg6;
    ConnectorsArray = arg7;
    ActiveConnector = arg8;
    Id = 0;
}
