function scr_dungeonLoadGraph(arg0)
{
    var _floorGraph = ds_map_find_value(arg0, "Floor" + string(settings.CurrentFloor));
    var _size = ds_map_size(_floorGraph);
    var _key = ds_map_find_first(_floorGraph);
    __dsDebuggerMapClear(floorGraph);
    
    for (var i = 0; i < _size; i++)
    {
        if (_key == "contract_number" || _key == "Modification")
        {
            _key = ds_map_find_next(_floorGraph, _key);
        }
        else
        {
            var _node = ds_map_find_value(_floorGraph, _key);
            var _structName = ds_map_find_value(_node, "struct");
            var _struct = scr_dungeonGetRoomStructByName(_structName);
            
            if (_struct == -4)
            {
                var _roomMap = ds_map_find_value(global.presets_map_dungeon, _structName);
                var _roomName = ds_map_find_value(_roomMap, "name");
                var _roomSettings = ds_map_find_value(_roomMap, "roomSettings");
                var _roomWidth = ds_map_find_value(_roomSettings, "Width");
                var _roomHeight = ds_map_find_value(_roomSettings, "Height");
                var _width = _roomWidth div 26;
                var _height = _roomHeight div 26;
                var _tilesInfo = scr_dungeonStartParsingRoom(_roomName, _width, _height);
                _struct = new ctr_roomStruct(_roomName, _tilesInfo[0], _width, _height, 0, 0, ds_map_find_value(_node, "role"), _tilesInfo[1]);
            }
            
            _struct.X = ds_map_find_value(_node, "X");
            _struct.Y = ds_map_find_value(_node, "Y");
            _struct.Id = ds_map_find_value(_node, "structId");
            var _activeConnectors = scr_dungeonConnectsParser(ds_map_find_value(_node, "activeConnector"));
            var _connectors = scr_dungeonConnectsParser(ds_map_find_value(_node, "connectorsArray"));
            _struct.ActiveConnector = _activeConnectors;
            _struct.ConnectorsArray = _connectors;
            scr_dungeonCreateRoomNode(floorGraph, ds_map_find_value(_node, "name"), ds_map_find_value(_node, "role"), _struct, ds_map_find_value(_node, "north"), ds_map_find_value(_node, "west"), ds_map_find_value(_node, "east"), ds_map_find_value(_node, "south"), ds_map_find_value(_node, "id"));
            _key = ds_map_find_next(_floorGraph, _key);
        }
    }
}
