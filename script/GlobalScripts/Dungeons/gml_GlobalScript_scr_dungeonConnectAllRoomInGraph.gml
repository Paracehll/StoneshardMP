function scr_dungeonConnectAllRoomInGraph()
{
    var _mapSize = ds_map_size(floorGraph);
    var _nodesArray = array_create(0);
    var _key = ds_map_find_first(floorGraph);
    
    for (var i = 0; i < _mapSize; i++)
    {
        var _node = ds_map_find_value(floorGraph, _key);
        var _nodeId = ds_map_find_value(_node, "id");
        array_push(_nodesArray, 
        {
            node: _node,
            id: _nodeId
        });
        var _struct = ds_map_find_value(_node, "struct");
        scr_dungeonBacupConnectors(_struct);
        _key = ds_map_find_next(floorGraph, _key);
    }
    
    array_sort(_nodesArray, function(arg0, arg1)
    {
        return arg0.id > arg1.id;
    });
    var _nodeArraySize = array_length(_nodesArray);
    
    for (var i = 0; i < _nodeArraySize; i++)
    {
        var _node = _nodesArray[i].node;
        var _structA = ds_map_find_value(_node, "struct");
        var _connectorsArray = _structA.ActiveConnector;
        var _connectorsArraySize = array_length(_connectorsArray);
        var j = _connectorsArraySize - 1;
        
        while (j >= 0)
        {
            var _connect = _connectorsArray[j];
            var _nodeBName = ds_map_find_value(_node, _connect.Type);
            var _structB = ds_map_find_value(ds_map_find_value(floorGraph, _nodeBName), "struct");
            var _nextConnectActiveArraySize = array_length(_structB.ActiveConnector);
            var _nextConnect;
            
            for (var k = 0; k < _nextConnectActiveArraySize; k++)
            {
                var _nextConnect2 = _structB.ActiveConnector[k];
                
                if (_nextConnect2.Type == scr_dungeonGetMirrowDirection(_connect.Type, true))
                    _nextConnect = _nextConnect2;
            }
            
            var _hasDoor = _connect.HasDoor || _nextConnect.HasDoor;
            scr_dungeonConnectRoom(_structA, _structB, _connect, _nextConnect, _hasDoor);
            _structA.DeleteConector(_connect.Id, true);
            _structB.DeleteConector(_nextConnect.Id, true);
            j--;
        }
    }
    
    _key = ds_map_find_first(floorGraph);
    
    for (var i = 0; i < _mapSize; i++)
    {
        var _node = ds_map_find_value(floorGraph, _key);
        var _nodeId = ds_map_find_value(_node, "id");
        var _struct = ds_map_find_value(_node, "struct");
        scr_dungeonReturnConnectors(_struct);
        _key = ds_map_find_next(floorGraph, _key);
    }
}
