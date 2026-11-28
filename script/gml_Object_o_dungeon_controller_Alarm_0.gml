if (settings.DungeonType == "Cave")
{
    scr_dungeonFloorSeedSet();
    var _dsize = ds_map_size(floorGraph);
    var _key = ds_map_find_first(floorGraph);
    var _nodesArray = array_create(0);
    
    for (var d = 0; d < _dsize; d++)
    {
        var _node = ds_map_find_value(floorGraph, _key);
        var _nodeId = ds_map_find_value(_node, "id");
        var _struct = ds_map_find_value(_node, "struct");
        scr_dungeonBacupConnectors(_struct);
        array_push(_nodesArray, 
        {
            node: _node,
            id: _nodeId
        });
        _key = ds_map_find_next(floorGraph, _key);
    }
    
    array_sort(_nodesArray, function(arg0, arg1)
    {
        return arg0.id > arg1.id;
    });
    var _nodeArraySize = array_length(_nodesArray);
    
    for (var r = 0; r < _nodeArraySize; r++)
    {
        var _node = _nodesArray[r].node;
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
            
            var _startX = (_connect.Type == "bigCave") ? ((_structA.X + _connect.X) * 26) : ((_structB.X + _nextConnect.X) * 26);
            var _startY = (_connect.Size == "bigCave") ? ((_structA.Y + _connect.Y) * 26) : ((_structB.Y + _nextConnect.Y) * 26);
            var _endX = _startX + 26;
            var _endY = _startY + 78;
            var _list = __dsDebuggerListCreate();
            var _wallToDestroy = collision_rectangle_list(_startX, _startY, _endX, _endY, o_wall_caves_destroy, false, true, _list, false);
            
            if (_wallToDestroy > 0)
            {
                for (var i = 0; i < _wallToDestroy; i++)
                {
                    with (ds_list_find_value(_list, i))
                        event_user(5);
                }
            }
            
            _list = __dsDebuggerListDestroy(_list);
            scr_dungeonFillGapInRoomConnect(_structA, _structB, _connect, _nextConnect);
            _structA.DeleteConector(_connect.Id, true);
            _structB.DeleteConector(_nextConnect.Id, true);
            j--;
        }
    }
    
    with (o_free_place)
        event_user(0);
    
    _key = ds_map_find_first(floorGraph);
    
    for (var i = 0; i < _nodeArraySize; i++)
    {
        var _node = ds_map_find_value(floorGraph, _key);
        var _nodeId = ds_map_find_value(_node, "id");
        var _struct = ds_map_find_value(_node, "struct");
        scr_dungeonReturnConnectors(_struct);
        _key = ds_map_find_next(floorGraph, _key);
    }
    
    randomize();
}
