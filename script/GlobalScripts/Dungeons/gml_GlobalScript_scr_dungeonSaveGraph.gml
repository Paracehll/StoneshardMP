function scr_dungeonSaveGraph()
{
    var _mainGraph = scr_dungeonGetSaveGraph();
    var _saveGraph = __dsDebuggerMapCreate();
    var _size = ds_map_size(floorGraph);
    var _key = ds_map_find_first(floorGraph);
    var _ids = "";
    
    for (var i = 0; i < _size; i++)
    {
        var _currentNode = ds_map_find_value(floorGraph, _key);
        var _node = __dsDebuggerMapCreate();
        ds_map_set(_node, "north", ds_map_find_value(_currentNode, "north"));
        ds_map_set(_node, "west", ds_map_find_value(_currentNode, "west"));
        ds_map_set(_node, "east", ds_map_find_value(_currentNode, "east"));
        ds_map_set(_node, "south", ds_map_find_value(_currentNode, "south"));
        ds_map_set(_node, "struct", ds_map_find_value(_currentNode, "struct").Name);
        ds_map_set(_node, "X", ds_map_find_value(_currentNode, "struct").X);
        ds_map_set(_node, "Y", ds_map_find_value(_currentNode, "struct").Y);
        ds_map_set(_node, "structId", ds_map_find_value(_currentNode, "struct").Id);
        ds_map_set(_node, "id", ds_map_find_value(_currentNode, "id"));
        var _connectors = ds_map_find_value(_currentNode, "struct").ActiveConnector;
        var _connectorsSize = array_length(_connectors);
        
        for (var j = 0; j < _connectorsSize; j++)
        {
            var _connector = _connectors[j];
            _ids += (string(_connector.Id) + ",");
            _ids += (string(_connector.X) + ",");
            _ids += (string(_connector.Y) + ",");
            _ids += (string(_connector.Type) + ",");
            _ids += (string(_connector.Size) + ",");
            _ids += (string(_connector.Modified) + ",");
            _ids += (string(_connector.HasCorridor) + ",");
            _ids += (string(_connector.IsSecret) + ",");
            _ids += (string(_connector.HasDoor) + ",");
            _ids += (string(_connector.IsDebrice) + ",");
            _ids += ";";
        }
        
        ds_map_set(_node, "activeConnector", _ids);
        _ids = "";
        _connectors = ds_map_find_value(_currentNode, "struct").ConnectorsArray;
        _connectorsSize = array_length(_connectors);
        
        for (var j = 0; j < _connectorsSize; j++)
        {
            var _connector = _connectors[j];
            _ids += (string(_connector.Id) + ",");
            _ids += (string(_connector.X) + ",");
            _ids += (string(_connector.Y) + ",");
            _ids += (string(_connector.Type) + ",");
            _ids += (string(_connector.Size) + ",");
            _ids += (string(_connector.Modified) + ",");
            _ids += (string(_connector.HasCorridor) + ",");
            _ids += (string(_connector.IsSecret) + ",");
            _ids += (string(_connector.HasDoor) + ",");
            _ids += (string(_connector.IsDebrice) + ",");
            _ids += ";";
        }
        
        ds_map_set(_node, "connectorsArray", _ids);
        _ids = "";
        ds_map_set(_node, "role", ds_map_find_value(_currentNode, "role"));
        ds_map_set(_node, "name", ds_map_find_value(_currentNode, "name"));
        ds_map_add_map(_saveGraph, ds_map_find_value(_node, "name"), _node);
        _key = ds_map_find_next(floorGraph, _key);
    }
    
    ds_map_add_map(_mainGraph, "Floor" + string(settings.CurrentFloor), _saveGraph);
    return _saveGraph;
}
